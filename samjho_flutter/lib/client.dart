import 'local_lesson.dart';

/// The browser-only copy keeps the same `client.lesson` calls as the full app,
/// answered from a recorded class instead of a Serverpod server.
class LocalClient {
  final lesson = LocalLesson();
}

final client = LocalClient();
