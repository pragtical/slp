import 'dart:developer';

/// Add to the timeline.
///
/// Timeline's methods add synchronous events to the timeline. When generating a timeline in Chrome's tracing format, using Timeline generates "Complete" events. Timeline's startSync and finishSync can be used explicitly, or implicitly by wrapping a closure in timeSync. For example:
class Timeline {

  /// Finish the last synchronous operation that was started.
  static void finishSync();

  /// Emit an instant event.
  static void instantSync(String name, { Map? arguments, });

  /// The current time stamp from the clock used by the timeline. Units are microseconds.
  ///
  /// When run on the Dart VM, uses the same monotonic clock as the embedding API's `Dart_TimelineGetMicros`.
  int now;

  /// Start a synchronous operation labeled `name`. Optionally takes a Map of `arguments`. This slice may also optionally be associated with a Flow event. This operation must be finished before returning to the event queue.
  static void startSync(String name, { Map? arguments, Flow? flow, });

  /// A utility method to time a synchronous `function`. Internally calls `function` bracketed by calls to startSync and finishSync.
  static T timeSync<T>(String name, TimelineSyncFunction<T> function, { Map? arguments, Flow? flow, });

}
