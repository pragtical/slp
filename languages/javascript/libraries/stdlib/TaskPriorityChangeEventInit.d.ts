/**
 * Pass an options object to `new TaskPriorityChangeEvent()`. Include `previousPriority`.
 */
declare class TaskPriorityChangeEventInit extends EventInit {

  /**
   * A string indicating the _previous_ priority of the task.
   */
  previousPriority: TaskPriority;
}
