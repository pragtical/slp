/**
 * The **`TaskPriorityChangeEvent`** is the interface for the prioritychange event.
 */
declare class TaskPriorityChangeEvent extends Event {

  /**
   * The **`previousPriority`** read-only property of the TaskPriorityChangeEvent interface returns the priority of the corresponding TaskSignal before it was changed and this prioritychange event was emitted.
   */
  previousPriority: TaskPriority;

  /**
   * Prototype shared by instances of `TaskPriorityChangeEvent`. Use it to inspect the instance API.
   */
  static prototype: TaskPriorityChangeEvent;

  /**
   * Construct an instance with `new TaskPriorityChangeEvent(type, priorityChangeEventInitDict)`.
   *
   * The **`TaskPriorityChangeEvent`** is the interface for the prioritychange event.
   */
  constructor(type: string, priorityChangeEventInitDict: TaskPriorityChangeEventInit);
}
