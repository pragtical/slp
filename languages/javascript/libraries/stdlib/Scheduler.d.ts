/**
 * The **`Scheduler`** interface of the Prioritized Task Scheduling API provides methods for scheduling prioritized tasks.
 */
declare class Scheduler {

  /**
   * The **`postTask()`** method of the Scheduler interface is used for adding tasks to be scheduled according to their priority.
   */
  postTask(callback: SchedulerPostTaskCallback, options?: SchedulerPostTaskOptions): Promise<any>;

  /**
   * The **`yield()`** method of the Scheduler interface is used for yielding to the main thread during a task and continuing execution later, with the continuation scheduled as a prioritized task (see the Prioritized Task Scheduling API for more information). This allows long-running work to be broken up so the browser stays responsive.
   */
  yield(): Promise<void>;

  /**
   * Prototype shared by instances of `Scheduler`. Use it to inspect the instance API.
   */
  static prototype: Scheduler;

  /**
   * Construct an instance with `new Scheduler()`.
   *
   * The **`Scheduler`** interface of the Prioritized Task Scheduling API provides methods for scheduling prioritized tasks.
   */
  constructor();
}
