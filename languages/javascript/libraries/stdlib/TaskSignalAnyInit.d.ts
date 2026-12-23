/**
 * Options for task signal any. Supported fields include `priority`.
 */
declare class TaskSignalAnyInit {

  /**
   * The priority of the signal associated with this `TaskController`.
   */
  priority: TaskPriority | TaskSignal;
}
