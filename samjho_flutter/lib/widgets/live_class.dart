import 'dart:async';
import 'dart:math';

import 'package:samjho_client/samjho_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../client.dart';

const languageNames = <String, String>{
  'en': 'English',
  'hi': 'हिन्दी',
  'bn': 'বাংলা',
  'ta': 'தமிழ்',
  'te': 'తెలుగు',
  'mr': 'मराठी',
  'kn': 'ಕನ್ನಡ',
  'ml': 'മലയാളം',
  'gu': 'ગુજરાતી',
  'pa': 'ਪੰਜਾਬੀ',
  'ur': 'اردو',
  'or': 'ଓଡ଼ିଆ',
};

const languageEnglish = <String, String>{
  'en': 'English',
  'hi': 'Hindi',
  'bn': 'Bengali',
  'ta': 'Tamil',
  'te': 'Telugu',
  'mr': 'Marathi',
  'kn': 'Kannada',
  'ml': 'Malayalam',
  'gu': 'Gujarati',
  'pa': 'Punjabi',
  'ur': 'Urdu',
  'or': 'Odia',
};

/// One class's live state, fed by a Serverpod stream that reconnects itself.
class LiveClass extends ChangeNotifier {
  LiveClass(String code) : code = code.trim().toUpperCase() {
    _load();
  }

  final String code;
  String title = '';
  String status = 'live';
  List<String> languages = [];
  final List<CaptionView> captions = [];
  int lostTotal = 0;
  String? error;
  String? notice;
  bool connected = false;
  int recapVersion = 0;

  StreamSubscription<RoomUpdate>? _sub;
  Timer? _retry;
  Timer? _noticeTimer;
  bool _disposed = false;

  Future<void> _load() async {
    try {
      final info = await client.lesson.getClass(code);
      title = info.title;
      status = info.status;
      languages = info.languages;
      lostTotal = info.lostTotal;
      captions
        ..clear()
        ..addAll(info.captions);
      error = null;
      _notify();
      _connect();
      unawaited(_backfill());
    } on SamjhoException catch (e) {
      error = e.message;
      _notify();
    } catch (_) {
      _scheduleRetry(_load);
    }
  }

  /// The live stream starts a moment after the first load, so a line said
  /// in between would never arrive. Load again shortly after subscribing and
  /// add any lines that are missing (lines already on screen are kept).
  Future<void> _backfill() async {
    for (final wait in const [Duration(seconds: 1), Duration(seconds: 4)]) {
      await Future<void>.delayed(wait);
      if (_disposed) return;
      try {
        final info = await client.lesson.getClass(code);
        final have = {for (final c in captions) c.seq};
        final missing = info.captions.where((c) => !have.contains(c.seq));
        if (missing.isEmpty && info.lostTotal <= lostTotal) continue;
        captions
          ..addAll(missing)
          ..sort((a, b) => a.seq.compareTo(b.seq));
        if (info.lostTotal > lostTotal) lostTotal = info.lostTotal;
        _notify();
      } catch (_) {
        // The stream's own retry reloads everything if the server is gone.
      }
    }
  }

  void _connect() {
    _sub?.cancel();
    _sub = client.lesson
        .watch(code)
        .listen(
          (u) {
            connected = true;
            _apply(u);
          },
          onError: (Object e) {
            connected = false;
            _notify();
            // Reload, then reconnect, so nothing said while offline is missed.
            _scheduleRetry(_load);
          },
          onDone: () {
            connected = false;
            _notify();
            _scheduleRetry(_load);
          },
        );
    connected = true;
  }

  void _apply(RoomUpdate u) {
    switch (u.kind) {
      case 'caption':
        final c = u.caption!;
        captions.removeWhere((x) => x.seq == c.seq);
        captions.add(c);
        captions.sort((a, b) => a.seq.compareTo(b.seq));
      case 'lost':
        final i = captions.indexWhere((x) => x.seq == u.seq);
        if (i >= 0) captions[i] = captions[i].copyWith(lost: u.lost);
        lostTotal = u.lostTotal ?? lostTotal;
      case 'languages':
        languages = u.languages ?? languages;
      case 'status':
        status = u.status ?? status;
      case 'recap':
        recapVersion++;
      case 'notice':
        notice = u.message;
        _noticeTimer?.cancel();
        _noticeTimer = Timer(const Duration(seconds: 4), () {
          notice = null;
          _notify();
        });
    }
    _notify();
  }

  void _scheduleRetry(Future<void> Function() fn) {
    if (_disposed) return;
    _retry?.cancel();
    _retry = Timer(const Duration(seconds: 2), fn);
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _retry?.cancel();
    _noticeTimer?.cancel();
    _sub?.cancel();
    super.dispose();
  }
}

/// Small browser store: the teacher key, the student's id and language.
class LocalStore {
  static Future<SharedPreferences> get _p => SharedPreferences.getInstance();

  static Future<void> saveTeacherKey(String code, String key) async =>
      (await _p).setString('teacher_$code', key);
  static Future<String?> teacherKey(String code) async =>
      (await _p).getString('teacher_$code');

  static Future<String> studentId() async {
    final p = await _p;
    var id = p.getString('student_id');
    if (id == null) {
      final r = Random.secure();
      id =
          'st-${List.generate(16, (_) => r.nextInt(16).toRadixString(16)).join()}';
      await p.setString('student_id', id);
    }
    return id;
  }

  static Future<void> saveLanguage(String lang) async =>
      (await _p).setString('language', lang);
  static Future<String?> language() async => (await _p).getString('language');
}

String appLink(String param, String code) =>
    '${Uri.base.origin}${Uri.base.path}?$param=$code';

void showError(BuildContext context, Object e) {
  final msg = e is SamjhoException
      ? e.message
      : 'Could not reach the server. Try again.';
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
}

class LiveDot extends StatelessWidget {
  const LiveDot({super.key, required this.live, this.ended = false});
  final bool live;
  final bool ended;

  @override
  Widget build(BuildContext context) {
    final color = ended
        ? Colors.grey
        : live
        ? const Color(0xFF1DB954)
        : Colors.orange;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 6),
        Text(
          ended ? 'ENDED' : (live ? 'LIVE' : 'reconnecting…'),
          style: TextStyle(color: color, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

class PageBody extends StatelessWidget {
  const PageBody({
    super.key,
    required this.child,
    this.maxWidth = 640,
    this.centered = false,
  });
  final Widget child;
  final double maxWidth;

  /// Center vertically (home page). Live screens start at the top so new
  /// content doesn't shift the layout.
  final bool centered;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: Align(
      alignment: centered ? Alignment.center : Alignment.topCenter,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: child,
        ),
      ),
    ),
  );
}

/// The end-of-class recap in one language.
class RecapView extends StatefulWidget {
  const RecapView({
    super.key,
    required this.live,
    required this.lang,
    this.dark = false,
    this.onRetry,
  });
  final LiveClass live;
  final String lang;
  final bool dark;

  /// Teacher only: asks the server to build the recap again.
  final Future<void> Function()? onRetry;

  @override
  State<RecapView> createState() => _RecapViewState();
}

class _RecapViewState extends State<RecapView> {
  List<RecapPoint>? _points;
  bool _loading = true;
  int _version = -1;
  String _lang = '';

  void _maybeLoad() {
    if (_version == widget.live.recapVersion && _lang == widget.lang) return;
    _version = widget.live.recapVersion;
    _lang = widget.lang;
    _loading = true;
    client.lesson
        .getRecap(widget.live.code, widget.lang)
        .then((p) {
          if (mounted) {
            setState(() {
              _points = p;
              _loading = false;
            });
          }
        })
        .catchError((_) {
          if (mounted) setState(() => _loading = false);
        });
  }

  @override
  Widget build(BuildContext context) {
    _maybeLoad();
    final t = Theme.of(context).textTheme;
    final fg = widget.dark ? Colors.white : null;
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            SizedBox(width: 12),
            Text('Making the recap of the confusing parts…'),
          ],
        ),
      );
    }
    final points = _points;
    if (points == null) {
      // Built in the background after class; a "recap" update reloads it.
      return Row(
        children: [
          const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Making the recap of the confusing parts…',
              style: TextStyle(color: fg),
            ),
          ),
          if (widget.onRetry != null)
            TextButton(
              onPressed: () => widget.onRetry!().catchError((_) {}),
              child: const Text('Try again'),
            ),
        ],
      );
    }
    if (points.isEmpty) {
      return Text(
        'Nobody tapped "I\'m lost" in this class. 🎉',
        style: t.titleMedium!.copyWith(color: fg),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Recap: where the class got lost',
          style: t.titleLarge!.copyWith(fontWeight: FontWeight.w800, color: fg),
        ),
        const SizedBox(height: 8),
        for (final p in points)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.help_outline, color: Color(0xFFE5484D)),
                      const SizedBox(width: 6),
                      Text(
                        '${p.lost} lost · line ${p.seq}',
                        style: t.labelLarge,
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '“${p.said}”',
                    style: t.bodyLarge!.copyWith(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 8),
                  Text(p.explain, style: t.bodyLarge),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
