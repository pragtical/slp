/**
 * Extends `AbortSignalEventMap` with task signal event map behavior. Pass to `TaskSignal.addEventListener()` and `TaskSignal.removeEventListener()`.
 */
declare class TaskSignalEventMap extends AbortSignalEventMap {

  /**
   * The `prioritychange` event supplies a `TaskPriorityChangeEvent` to a listener registered for this name.
   */
  prioritychange: TaskPriorityChangeEvent;
}
