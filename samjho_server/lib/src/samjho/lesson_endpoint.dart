import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'ai.dart';
import 'audio.dart';
import 'languages.dart';
import 'prompts.dart';

/// A live class: the teacher speaks, every student reads it in their own
/// language, and anonymous "I'm lost" taps show the teacher where the room
/// got confused.
class LessonEndpoint extends Endpoint {
  /// Tests set this to a fake AI.
  static Ai? aiOverride;
  static Ai? _ai;

  /// The second pass that re-translates each line from its text after it
  /// is shown (cleaner than the audio pass). Tests leave it null, so only the fast path runs there.
  static Ai? polishOverride;
  static Ai? _polishAi;

  /// One polish chain per class; skipped when it falls too far behind.
  static final _polishQueues = <String, Future<void>>{};
  static final _polishPending = <String, int>{};
  static const _maxPolishBacklog = 4;

  /// After a rate-limit reply, polishing pauses so live captions keep the
  /// quota; skipped lines are polished after class.
  static DateTime _polishPausedUntil = DateTime(2000);

  /// Lines already polished (or being polished), by caption id.
  static final _polished = <int>{};
  static String? _aiKey;

  static final _rng = Random.secure();
  static const _alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// One processing chain per class keeps captions in spoken order.
  static final _queues = <String, Future<void>>{};
  static final _pending = <String, int>{};
  static const _maxBacklog = 5;

  /// Last "I'm lost" tap per student, to stop button mashing.
  static final _lastTap = <String, DateTime>{};
  static const tapCooldown = Duration(seconds: 10);

  static String _token(int n) =>
      List.generate(n, (_) => _alphabet[_rng.nextInt(_alphabet.length)]).join();
  static String channel(String code) => 'samjho_$code';
  static String normalizeCode(String code) =>
      code.trim().toUpperCase().replaceAll(RegExp(r'[^A-Z0-9]'), '');

  Ai _aiFor(Session session) {
    final override = aiOverride;
    if (override != null) return override;
    final key = session.passwords['geminiApiKey'];
    if (key == null || key.isEmpty) {
      throw SamjhoException(
        message: 'Live captions are not set up on this server yet.',
      );
    }
    if (_ai == null || _aiKey != key) {
      _ai = GeminiAi(key);
      _aiKey = key;
    }
    return _ai!;
  }

  Ai? _polishAiFor(Session session) {
    if (aiOverride != null) return polishOverride;
    final key = session.passwords['geminiApiKey'];
    if (key == null || key.isEmpty) return null;
    if (_polishAi == null || _aiKey != key) {
      _polishAi = GeminiAi(key, models: GeminiAi.polishModels());
    }
    return _polishAi;
  }

  /// Shows the fast caption now; a better translation replaces it in place
  /// a few seconds later. If the better model is slow or busy, the fast
  /// version simply stays.
  void _schedulePolish(
    Session session,
    String code,
    int captionId, {
    bool force = false,
  }) {
    final ai = _polishAiFor(session);
    if (ai == null || _polished.contains(captionId)) return;
    final pending = _polishPending[code] ?? 0;
    // Live, skip lines when far behind; they are caught up after class.
    if (!force &&
        (pending >= _maxPolishBacklog ||
            DateTime.now().isBefore(_polishPausedUntil))) {
      return;
    }
    _polished.add(captionId);
    _polishPending[code] = pending + 1;
    final pod = session.serverpod;
    final prev = _polishQueues[code] ?? Future<void>.value();
    _polishQueues[code] = prev.then((_) async {
      try {
        await _polish(pod, ai, code, captionId);
      } finally {
        _polishPending[code] = (_polishPending[code] ?? 1) - 1;
      }
    });
  }

  Future<void> _polish(Serverpod pod, Ai ai, String code, int id) async {
    final session = await pod.createSession(enableLogging: true);
    try {
      final room = await _room(session, code);
      final langs = room.languages.isEmpty ? ['en'] : room.languages;
      final before = await Caption.db.findById(session, id);
      if (before == null) return;
      // Two tries: a line where some language came back in the wrong
      // script gets asked again, and the good parts of both are kept.
      final good = <String, String>{};
      for (var attempt = 0; attempt < 2; attempt++) {
        final reply = await ai.generate(
          textPrompt(langs, before.source),
          timeout: const Duration(seconds: 30),
        );
        final r = parseCaption(reply, langs);
        if (r != null) good.addAll({...r.translations, ...good});
        if (langs.every(good.containsKey)) break;
      }
      if (good.isEmpty) return;
      // Read again: students may have tapped "I'm lost" meanwhile.
      final now = await Caption.db.findById(session, id);
      if (now == null) return;
      now.translations = {
        ...now.translations,
        ...good,
        now.sourceLang: now.source,
      };
      final saved = await Caption.db.updateRow(
        session,
        now,
        columns: (t) => [t.translations],
      );
      await _post(
        session,
        code,
        RoomUpdate(kind: 'caption', caption: view(saved)),
      );
    } catch (e) {
      if ('$e'.contains('429')) {
        _polishPausedUntil = DateTime.now().add(const Duration(seconds: 60));
        _polished.remove(id); // try again after class
      }
      session.log('Polish skipped: $e', level: LogLevel.info);
    } finally {
      await session.close();
    }
  }

  Future<ClassRoom> _room(Session session, String code) async {
    final room = await ClassRoom.db.findFirstRow(
      session,
      where: (t) => t.code.equals(normalizeCode(code)),
    );
    if (room == null) {
      throw SamjhoException(message: 'No class found with code $code.');
    }
    return room;
  }

  Future<ClassRoom> _teacherRoom(
    Session session,
    String code,
    String teacherKey,
  ) async {
    final room = await _room(session, code);
    if (room.teacherKey != teacherKey) {
      throw SamjhoException(message: 'Only the teacher can do that.');
    }
    return room;
  }

  static CaptionView view(Caption c) => CaptionView(
    seq: c.seq,
    at: c.at,
    source: c.source,
    sourceLang: c.sourceLang,
    translations: c.translations,
    lost: c.lost,
  );

  Future<void> _post(Session session, String code, RoomUpdate update) =>
      session.messages.postMessage(channel(code), update);

  // ---------------------------------------------------------------- setup

  /// Starts a class and returns its join code and the teacher's key.
  Future<ClassCreated> createClass(Session session, String title) async {
    final clean = title.trim();
    if (clean.isEmpty || clean.length > 80) {
      throw SamjhoException(message: 'Give the class a title (1-80 letters).');
    }
    for (var attempt = 0; attempt < 5; attempt++) {
      final code = _token(6);
      if (await ClassRoom.db.count(session, where: (t) => t.code.equals(code)) >
          0) {
        continue;
      }
      final room = await ClassRoom.db.insertRow(
        session,
        ClassRoom(
          code: code,
          title: clean,
          teacherKey: _token(24),
          languages: [],
          status: 'live',
          createdAt: DateTime.now().toUtc(),
        ),
      );
      return ClassCreated(code: room.code, teacherKey: room.teacherKey);
    }
    throw SamjhoException(message: 'Could not create a class, try again.');
  }

  /// Everything a screen needs on first load.
  Future<RoomInfo> getClass(Session session, String code) async {
    final room = await _room(session, code);
    final captions = await Caption.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.seq.desc(),
      limit: 300,
    );
    final lostTotal = await LostTap.db.count(
      session,
      where: (t) => t.roomId.equals(room.id!),
    );
    return RoomInfo(
      code: room.code,
      title: room.title,
      status: room.status,
      languages: room.languages,
      captions: captions.reversed.map(view).toList(),
      lostTotal: lostTotal,
    );
  }

  /// A student picks their language; new languages are added to the class.
  Future<List<String>> pickLanguage(
    Session session,
    String code,
    String lang,
  ) async {
    if (!isSupportedLanguage(lang)) {
      throw SamjhoException(message: 'Unsupported language.');
    }
    final room = await _room(session, code);
    if (room.languages.contains(lang)) return room.languages;
    if (room.languages.length >= maxLanguages) {
      throw SamjhoException(
        message:
            'This class already has $maxLanguages languages: '
            '${room.languages.map((l) => languageNames[l]).join(', ')}.',
      );
    }
    room.languages = [...room.languages, lang];
    await ClassRoom.db.updateRow(session, room, columns: (t) => [t.languages]);
    await _post(
      session,
      room.code,
      RoomUpdate(kind: 'languages', languages: room.languages),
    );
    return room.languages;
  }

  /// Live updates for one class: new captions, lost taps, status, recap.
  Stream<RoomUpdate> watch(Session session, String code) async* {
    final room = await _room(session, code);
    yield* session.messages.createStream<RoomUpdate>(channel(room.code));
  }

  // ------------------------------------------------------------- speaking

  /// The teacher's microphone: 16 kHz mono PCM16 audio, streamed live.
  /// An empty packet means "stopped speaking" (sent by the app on Stop, so
  /// the call ends cleanly even if the connection does not close the
  /// stream). Returns when every queued line is captioned.
  Future<void> teach(
    Session session,
    String code,
    String teacherKey,
    Stream<ByteData> audio,
  ) async {
    final room = await _teacherRoom(session, code, teacherKey);
    if (room.status != 'live') {
      throw SamjhoException(message: 'This class has ended.');
    }
    final ai = _aiFor(session);
    final chunker = Chunker();
    await for (final data in audio) {
      if (data.lengthInBytes == 0) break;
      final bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      for (final chunk in chunker.add(bytes)) {
        _enqueueAudio(session, ai, room, chunk);
      }
    }
    final last = chunker.flush();
    if (last != null) _enqueueAudio(session, ai, room, last);
    await (_queues[room.code] ?? Future<void>.value());
  }

  void _enqueueAudio(Session session, Ai ai, ClassRoom room, Uint8List pcm) {
    final pending = _pending[room.code] ?? 0;
    if (pending >= _maxBacklog) {
      // Better to skip a line than to fall minutes behind the teacher.
      unawaited(
        _post(
          session,
          room.code,
          RoomUpdate(kind: 'notice', message: 'Captions are catching up…'),
        ),
      );
      return;
    }
    _enqueue(room.code, () => _captionAudio(session, ai, room, pcm));
  }

  Future<T> _enqueue<T>(String code, Future<T> Function() task) {
    _pending[code] = (_pending[code] ?? 0) + 1;
    final result = Completer<T>();
    final prev = _queues[code] ?? Future<void>.value();
    final next = prev.then((_) async {
      try {
        result.complete(await task());
      } catch (e, st) {
        result.completeError(e, st);
      } finally {
        _pending[code] = (_pending[code] ?? 1) - 1;
      }
    });
    _queues[code] = next;
    return result.future;
  }

  Future<void> _captionAudio(
    Session session,
    Ai ai,
    ClassRoom room,
    Uint8List pcm, {
    bool retry = true,
  }) async {
    try {
      final fresh = await _room(session, room.code);
      final langs = fresh.languages.isEmpty ? ['en'] : fresh.languages;
      final previous = await _lastLine(session, fresh.id!);
      final reply = await ai.generate(
        captionPrompt(langs, previous),
        wav: wavFromPcm(pcm),
        timeout: const Duration(seconds: 20),
      );
      final result = parseCaption(reply, langs);
      if (result == null) {
        session.log('Caption empty: $reply', level: LogLevel.info);
        return;
      }
      final saved = await _saveCaption(session, fresh, result);
      _schedulePolish(session, fresh.code, saved.id!);
    } catch (e) {
      session.log('Caption failed: $e', level: LogLevel.warning);
      // Demand spikes pass quickly: give the same line one more go.
      if (retry) {
        await Future<void>.delayed(const Duration(seconds: 1));
        return _captionAudio(session, ai, room, pcm, retry: false);
      }
      await _post(
        session,
        room.code,
        RoomUpdate(kind: 'notice', message: 'Missed one line (AI busy).'),
      );
    }
  }

  /// The teacher types a line instead of speaking (noisy room, no mic).
  Future<void> typeLine(
    Session session,
    String code,
    String teacherKey,
    String text,
  ) async {
    final room = await _teacherRoom(session, code, teacherKey);
    final clean = text.trim();
    if (clean.isEmpty || clean.length > 400) {
      throw SamjhoException(message: 'Type a line (1-400 letters).');
    }
    if (room.status != 'live') {
      throw SamjhoException(message: 'This class has ended.');
    }
    final ai = _aiFor(session);
    await _enqueue(room.code, () async {
      final fresh = await _room(session, room.code);
      final langs = fresh.languages.isEmpty ? ['en'] : fresh.languages;
      String reply;
      try {
        reply = await ai.generate(
          textPrompt(langs, clean),
          timeout: const Duration(seconds: 20),
        );
      } on AiUnavailable {
        throw SamjhoException(message: 'Translation is busy, try again.');
      }
      final result =
          parseCaption(reply, langs) ?? CaptionResult(clean, 'en', {});
      final saved = await _saveCaption(
        session,
        fresh,
        CaptionResult(clean, result.sourceLang, result.translations),
      );
      _schedulePolish(session, fresh.code, saved.id!);
    });
  }

  Future<String> _lastLine(Session session, int roomId) async {
    final last = await Caption.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(roomId),
      orderBy: (t) => t.seq.desc(),
    );
    return last?.source ?? '';
  }

  /// Stores a caption and pushes it to every screen in the class.
  /// Always runs inside the class's queue, so sequence numbers never clash.
  Future<Caption> _saveCaption(
    Session session,
    ClassRoom room,
    CaptionResult r,
  ) async {
    final last = await Caption.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.seq.desc(),
    );
    final caption = await Caption.db.insertRow(
      session,
      Caption(
        roomId: room.id!,
        seq: (last?.seq ?? 0) + 1,
        at: DateTime.now().toUtc(),
        source: r.source,
        sourceLang: r.sourceLang,
        translations: r.translations,
        lost: 0,
      ),
    );
    await _post(
      session,
      room.code,
      RoomUpdate(kind: 'caption', caption: view(caption)),
    );
    return caption;
  }

  /// Saves a caption from outside a teacher call (used by the demo replay).
  Future<Caption> _saveCaptionQueued(
    Session session,
    ClassRoom room,
    CaptionResult r,
  ) => _enqueue(room.code, () => _saveCaption(session, room, r));

  // ------------------------------------------------------------ "I'm lost"

  /// A student taps "I'm lost" while reading line [seq]. Anonymous: the
  /// student id is a random id kept in their browser.
  Future<void> lost(
    Session session,
    String code,
    String studentId,
    int seq,
  ) async {
    final room = await _room(session, code);
    if (room.status != 'live') {
      throw SamjhoException(message: 'This class has ended.');
    }
    if (studentId.length < 8 || studentId.length > 64) {
      throw SamjhoException(message: 'Bad student id.');
    }
    final tapKey = '${room.code}|$studentId';
    final now = DateTime.now().toUtc();
    final previous = _lastTap[tapKey];
    if (previous != null && now.difference(previous) < tapCooldown) return;
    _lastTap[tapKey] = now;

    final caption = await Caption.db.findFirstRow(
      session,
      where: (t) => t.roomId.equals(room.id!) & t.seq.equals(seq),
    );
    if (caption == null) {
      throw SamjhoException(message: 'Wait for the first line, then tap.');
    }
    await LostTap.db.insertRow(
      session,
      LostTap(roomId: room.id!, seq: seq, studentId: studentId, at: now),
    );
    final updated = await session.db.unsafeQuery(
      'UPDATE caption SET "lost" = "lost" + 1 WHERE id = @id RETURNING "lost"',
      parameters: QueryParameters.named({'id': caption.id}),
    );
    final total = await LostTap.db.count(
      session,
      where: (t) => t.roomId.equals(room.id!),
    );
    await _post(
      session,
      room.code,
      RoomUpdate(
        kind: 'lost',
        seq: seq,
        lost: updated.first.first as int,
        lostTotal: total,
      ),
    );
  }

  // ---------------------------------------------------------------- recap

  /// Ends the class and builds the recap of the moments students got lost.
  Future<void> endClass(Session session, String code, String teacherKey) async {
    final room = await _teacherRoom(session, code, teacherKey);
    if (room.status == 'live') {
      room.status = 'ended';
      room.endedAt = DateTime.now().toUtc();
      await ClassRoom.db.updateRow(
        session,
        room,
        columns: (t) => [t.status, t.endedAt],
      );
      await _post(
        session,
        room.code,
        RoomUpdate(kind: 'status', status: 'ended'),
      );
    }
    _startRecap(session, room.code);
  }

  /// The recap can take a while with the better model, so calls return now
  /// and screens get a "recap" update when it is ready.
  void _startRecap(Session session, String code) {
    final pod = session.serverpod;
    final before = _recapJobs[code] ?? Future<void>.value();
    _recapJobs[code] = before.then((_) async {
      await (_queues[code] ?? Future<void>.value());
      // The caller's session is closed by now: use one of our own.
      final s = await pod.createSession(enableLogging: true);
      try {
        // Polish the lines skipped while the class was live.
        final room = await _room(s, code);
        final lines = await Caption.db.find(
          s,
          where: (t) => t.roomId.equals(room.id!),
        );
        for (final line in lines) {
          _schedulePolish(s, code, line.id!, force: true);
        }
        await (_polishQueues[code] ?? Future<void>.value());
        await _makeRecap(s, room);
      } catch (e) {
        s.log('Recap failed: $e', level: LogLevel.warning);
        await _post(
          s,
          code,
          RoomUpdate(
            kind: 'notice',
            message: 'Recap is busy. Tap "Try again".',
          ),
        );
      } finally {
        await s.close();
      }
    });
  }

  /// Finished when the recap started by [endClass] is saved (for tests).
  static Future<void> recapJob(String code) =>
      _recapJobs[normalizeCode(code)] ?? Future<void>.value();
  static final _recapJobs = <String, Future<void>>{};

  /// Builds (or rebuilds) the recap. Safe to call again if the AI was busy.
  Future<void> makeRecap(
    Session session,
    String code,
    String teacherKey,
  ) async {
    final room = await _teacherRoom(session, code, teacherKey);
    _startRecap(session, room.code);
  }

  Future<void> _makeRecap(Session session, ClassRoom room) async {
    final captions = await Caption.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
      orderBy: (t) => t.seq,
    );
    final moments = pickMoments(captions);
    final langs = {...room.languages, 'en'}.toList();
    final Map<String, List<RecapPoint>> byLang;
    if (moments.isEmpty) {
      byLang = {for (final l in langs) l: <RecapPoint>[]};
    } else {
      final transcript = _transcript(captions);
      final prompt = recapPrompt(langs, transcript, [
        for (final c in moments) (seq: c.seq, lost: c.lost, said: c.source),
      ]);
      // Not live, so the better model is worth the wait. If it is busy or
      // replies with something unusable, the fast model does it instead.
      Map<String, List<RecapPoint>>? fromBetter;
      final better = _polishAiFor(session);
      if (better != null) {
        try {
          final reply = await better.generate(
            prompt,
            timeout: const Duration(seconds: 40),
          );
          fromBetter = parseRecap(reply, langs, moments);
          if (fromBetter.values.every((p) => p.isEmpty)) {
            session.log('Better recap empty: ${reply.length} chars');
            fromBetter = null;
          }
        } catch (e) {
          session.log('Better recap skipped: $e', level: LogLevel.info);
        }
      }
      byLang =
          fromBetter ??
          parseRecap(
            await _aiFor(session).generate(
              prompt,
              timeout: const Duration(seconds: 60),
            ),
            langs,
            moments,
          );
    }
    await _saveRecap(session, room, byLang);
  }

  Future<void> _saveRecap(
    Session session,
    ClassRoom room,
    Map<String, List<RecapPoint>> byLang,
  ) async {
    await Recap.db.deleteWhere(
      session,
      where: (t) => t.roomId.equals(room.id!),
    );
    for (final e in byLang.entries) {
      await Recap.db.insertRow(
        session,
        Recap(roomId: room.id!, lang: e.key, points: e.value),
      );
    }
    await _post(session, room.code, RoomUpdate(kind: 'recap'));
  }

  /// The recap in one language (falls back to English).
  Future<List<RecapPoint>?> getRecap(
    Session session,
    String code,
    String lang,
  ) async {
    final room = await _room(session, code);
    final recaps = await Recap.db.find(
      session,
      where: (t) => t.roomId.equals(room.id!),
    );
    if (recaps.isEmpty) return null;
    final match =
        recaps.where((r) => r.lang == lang).firstOrNull ??
        recaps.where((r) => r.lang == 'en').firstOrNull ??
        recaps.first;
    return match.points;
  }

  // ----------------------------------------------------------------- demo

  /// Starts a private copy of a recorded real class and replays it live, so
  /// anyone can watch Samjho work without a microphone. Uses no AI calls.
  Future<ClassCreated> startDemo(Session session) async {
    final file = File('assets/demo_class.json');
    if (!file.existsSync()) {
      throw SamjhoException(message: 'The demo class is not available.');
    }
    final demo = jsonDecode(await file.readAsString()) as Map<String, dynamic>;
    final created = await createClass(session, demo['title'] as String);
    final room = await _room(session, created.code);
    room.languages = List<String>.from(demo['languages'] as List);
    await ClassRoom.db.updateRow(session, room, columns: (t) => [t.languages]);
    unawaited(_replay(session.serverpod, room, demo));
    return created;
  }

  Future<void> _replay(
    Serverpod pod,
    ClassRoom room,
    Map<String, dynamic> demo,
  ) async {
    final session = await pod.createSession(enableLogging: false);
    try {
      // Give the viewer's screen a moment to connect.
      await Future<void>.delayed(const Duration(seconds: 3));
      final lines = (demo['lines'] as List).cast<Map<String, dynamic>>();
      final taps = Map<String, dynamic>.from(demo['lost'] as Map? ?? {});
      for (var i = 0; i < lines.length; i++) {
        final line = lines[i];
        final gap = (line['gapMs'] as int? ?? 3500).clamp(1500, 6000);
        await Future<void>.delayed(Duration(milliseconds: gap));
        final caption = await _saveCaptionQueued(
          session,
          room,
          CaptionResult(
            line['source'] as String,
            line['sourceLang'] as String,
            Map<String, String>.from(line['translations'] as Map),
          ),
        );
        final count = taps['${i + 1}'] as int? ?? 0;
        for (var t = 0; t < count; t++) {
          await Future<void>.delayed(const Duration(milliseconds: 350));
          await lost(session, room.code, 'demo-student-$i-$t', caption.seq);
        }
      }
      await Future<void>.delayed(const Duration(seconds: 3));
      room.status = 'ended';
      room.endedAt = DateTime.now().toUtc();
      await ClassRoom.db.updateRow(
        session,
        room,
        columns: (t) => [t.status, t.endedAt],
      );
      await _post(
        session,
        room.code,
        RoomUpdate(kind: 'status', status: 'ended'),
      );
      final recap = Map<String, dynamic>.from(demo['recap'] as Map);
      final captions = await Caption.db.find(
        session,
        where: (t) => t.roomId.equals(room.id!),
      );
      final lostBySeq = {for (final c in captions) c.seq: c.lost};
      await _saveRecap(session, room, {
        for (final e in recap.entries)
          e.key: [
            for (final p in (e.value as List).cast<Map<String, dynamic>>())
              RecapPoint(
                seq: p['seq'] as int,
                lost: lostBySeq[p['seq']] ?? 0,
                said: p['said'] as String,
                explain: p['explain'] as String,
              ),
          ],
      });
    } catch (e) {
      session.log('Demo replay failed: $e', level: LogLevel.warning);
    } finally {
      await session.close();
    }
  }

  static String _transcript(List<Caption> captions) {
    final lines = captions.map((c) => '[${c.seq}] ${c.source}').toList();
    var text = lines.join('\n');
    // Keep the prompt small: the end of a long class matters most.
    if (text.length > 8000) text = text.substring(text.length - 8000);
    return text;
  }
}

/// The (up to) three lines with the most "I'm lost" taps, in spoken order.
List<Caption> pickMoments(List<Caption> captions) {
  final tapped = captions.where((c) => c.lost > 0).toList()
    ..sort((a, b) => b.lost != a.lost ? b.lost - a.lost : a.seq - b.seq);
  return (tapped.take(3).toList()..sort((a, b) => a.seq - b.seq));
}

Map<String, List<RecapPoint>> parseRecap(
  String reply,
  List<String> langs,
  List<Caption> moments,
) {
  final j = parseJsonObject(reply);
  final lostBySeq = {for (final m in moments) m.seq: m.lost};
  final out = <String, List<RecapPoint>>{};
  for (final lang in langs) {
    final items = j[lang];
    if (items is! List) continue;
    out[lang] = [
      for (final item in items.whereType<Map>())
        if (lostBySeq.containsKey(item['seq']))
          RecapPoint(
            seq: item['seq'] as int,
            lost: lostBySeq[item['seq']]!,
            said: (item['said'] as String? ?? '').trim(),
            explain: (item['explain'] as String? ?? '').trim(),
          ),
    ];
  }
  if (out.isEmpty) throw const FormatException('Recap had no languages');
  // A point written partly in the wrong script falls back to English.
  final english = {for (final p in out['en'] ?? <RecapPoint>[]) p.seq: p};
  for (final lang in out.keys.toList()) {
    out[lang] = [
      for (final p in out[lang]!)
        if (scriptOk(lang, p.explain))
          p
        else if (english[p.seq] != null)
          english[p.seq]!,
    ];
  }
  return out;
}
