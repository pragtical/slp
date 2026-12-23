/**
 * Options for worker. Supported fields include `credentials`, `name` and `type`.
 */
declare class WorkerOptions {

  /**
   * A string specifying whether the browser sends credentials when importing modules into a module worker.
   */
  credentials: RequestCredentials;

  /**
   * A string specifying an identifying name for the `DedicatedWorkerGlobalScope` representing the scope of the worker, which is mainly useful for debugging purposes.
   */
  name: string;

  /**
   * A string specifying the type of worker to create.
   */
  type: WorkerType;
}
