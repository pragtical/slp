import 'dart:developer';

/// An asynchronous task on the timeline. An asynchronous task can have many (nested) synchronous operations. Synchronous operations can live longer than the current isolate event. To pass a TimelineTask to another isolate, you must first call pass to get the task id and then construct a new TimelineTask in the other isolate.
class TimelineTask {

  /// Create a task. The task ID will be set by the system.
  ///
  /// If `parent` is provided, the parent's task ID is provided as argument 'parentId' when start is called. In DevTools, this argument will result in this TimelineTask being linked to the `parent` TimelineTask.
  TimelineTask({ TimelineTask? parent, String? filterKey, });

  /// Create a task with an explicit `taskId`. This is useful if you are passing a task from one isolate to another.
  ///
  /// Important note: only provide task IDs which have been obtained as a result of invoking TimelineTask.pass. Specifying a custom ID can lead to ID collisions, resulting in incorrect rendering of timeline events.
  TimelineTask.withTaskId(int taskId, { String? filterKey, });

  /// Finish the last synchronous operation that was started. Optionally takes a Map of `arguments`.
  void finish({ Map? arguments, });

  /// Emit an instant event for this task. Optionally takes a Map of `arguments`.
  void instant(String name, { Map? arguments, });

  /// Retrieve the TimelineTask's task id. Will throw an exception if the stack is not empty.
  int pass();

  /// Start a synchronous operation within this task named `name`. Optionally takes a Map of `arguments`.
  void start(String name, { Map? arguments, });

}
