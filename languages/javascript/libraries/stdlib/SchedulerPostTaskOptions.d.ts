/**
 * Options for scheduler post task. Pass to `Scheduler.postTask()`. Supported fields include `delay`, `priority` and `signal`.
 */
declare class SchedulerPostTaskOptions {

  /**
   * The minimum amount of time after which the task will be added to the scheduler queue, in whole milliseconds.
   */
  delay: number;

  /**
   * The immutable priority of the task.
   */
  priority: TaskPriority;

  /**
   * A `TaskSignal` or `AbortSignal` that can be used to abort the task (from its associated controller).
   */
  signal: AbortSignal;
}
