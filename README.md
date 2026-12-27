# Samjho: every student hears the class in their own language

**Live app (Serverpod Cloud):** https://baari-queue.serverpod.space/  
Tap **Watch a 1-minute demo class**, then open the student link (or scan the QR) in a second tab or on your phone and tap "I'm lost". Or start your own class and speak or type in Hindi, English or Hinglish.  
_(The address says "baari-queue" because Samjho reuses the Cloud project of my earlier CodeStorm entry.)_

**Demo video:** https://youtu.be/0AyADroGj_Y  
**Browser-only replay (no server):** https://tushararorata.github.io/samjho/

*Samjho* means "understand" in Hindi.

In many Indian classrooms the teacher speaks Hindi or English while some students think in Tamil, Bengali, Odia or Marathi, and the students who are lost are exactly the ones who don't raise a hand. Samjho fixes both:

1. **The teacher just talks** (Hindi, English or Hinglish) into a laptop or phone browser.
2. **Every student reads live captions in their own language**: 12 languages, each in its own script. They join by QR code, with no app and no sign-up.
3. **Students tap "I'm lost"** anonymously. The teacher sees a live **confusion timeline**: which exact sentence lost the room, and how many students.
4. **After class, everyone gets a recap of only those confusing parts**, re-explained simply in their own language.

A typed-line fallback covers noisy rooms. A **1-minute demo class** replays a recorded real class, so anyone can try it without a microphone.

## How it works

```
Teacher mic ──PCM audio over a Serverpod stream──► LessonEndpoint.teach
                                                    │ silence-aware chunker (cuts at pauses,
                                                    │ skips silence: a quiet room costs nothing)
                                                    ▼
                                         per-class queue ─► Gemini: transcribe + translate
                                                    │       into every language picked in the class
                                                    ▼
                         PostgreSQL (class_room, caption, lost_tap, recap)
                                                    │
        session.messages.postMessage('samjho_CODE', RoomUpdate) ──► every student + teacher screen
Student "I'm lost" ──► lost() ──► counter on that exact line ──► teacher's timeline, live
End class ──► the 3 most-tapped lines ──► Gemini recap in each language ──► students
```

| Serverpod feature | Where it is used |
|---|---|
| **Streaming parameter** (`Stream<ByteData>`) | the teacher's microphone streams raw audio to the server |
| **Streaming return** (`Stream<RoomUpdate>`) + **server events** | captions, taps, language changes and the recap reach every screen live |
| Typed models + generated client | `ClassRoom`, `Caption`, `LostTap`, `Recap`, `RoomUpdate`, `SamjhoException` |
| ORM, migrations, atomic SQL | per-line tap counter (`UPDATE … RETURNING`), recap per language |
| Passwords | the Gemini key lives in Serverpod passwords, never in the app |
| Background sessions (`pod.createSession`) | the demo class replays after the request returns |
| Flutter web served by Serverpod, one Cloud deploy | API, database and app on Serverpod Cloud |
| `serverpod_test` | endpoint and pipeline tests on an embedded PostgreSQL |

**Design choices**
- Captions are processed in a per-class queue, so lines always appear in spoken order. If the AI falls behind, the server skips a line and tells the room, rather than drifting minutes late.
- One AI call per spoken line covers *all* the class's languages, so 40 students cost the same as 1.
- Live captions use Gemini 3.1 Flash-Lite (about 1-2 s a line). Busy or rate-limited replies are retried, then other models are tried, so one busy model doesn't stop the class.
- A second pass re-translates each line from its text a moment later and updates it in place (cleaner wording). Translations with letters from the wrong script are rejected.
- The recap is built in the background after class; the teacher can retry it.
- "I'm lost" is anonymous (a random id in the browser) and rate-limited to one tap per 10 s per student.

## Run it locally

Needs Flutter 3.44.4+ and the Serverpod CLI 4.2 (`curl -fsSL https://serverpod.dev/install.sh | sh`). No Docker.

1. Get a Gemini API key from Google AI Studio and add it to `samjho_server/config/passwords.yaml` under `development:` as `geminiApiKey: '<your key>'` (this file is git-ignored).
2. Run:

```bash
cd samjho_server
serverpod run flutter_build
serverpod start
```

Open http://localhost:8082, start a class, and open the student link in a second tab. Microphones need https or localhost.

## Tests

```bash
cd samjho_server && dart test
```

These cover the chunker on real Hindi and English speech (cuts at pauses, never over 7 s, silence makes no AI calls), the WAV header, AI reply parsing (fenced JSON, made-up recap moments dropped), the live caption pipeline end to end with a fake AI, the tap counter and its cooldown, the recap with English fallback, teacher-only actions, and the language cap.

Built for CodeStorm (IGDTUW) with Flutter and Serverpod.
