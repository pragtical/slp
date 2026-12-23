/**
 * The **`PromiseRejectionEvent`** interface represents events which are sent to the global script context when JavaScript Promises are rejected. These events are particularly useful for telemetry and debugging purposes.
 */
declare class PromiseRejectionEvent extends Event {

  /**
   * The PromiseRejectionEvent interface's **`promise`** read-only property indicates the JavaScript Promise which was rejected. You can examine the event's PromiseRejectionEvent.reason property to learn why the promise was rejected.
   */
  promise: Promise<any>;

  /**
   * The PromiseRejectionEvent **`reason`** read-only property is any JavaScript value or Object which provides the reason passed into Promise.reject(). This in theory provides information about why the promise was rejected.
   */
  reason: any;

  /**
   * Prototype shared by instances of `PromiseRejectionEvent`. Use it to inspect the instance API.
   */
  static prototype: PromiseRejectionEvent;

  /**
   * Construct an instance with `new PromiseRejectionEvent(type, eventInitDict)`.
   *
   * The **`PromiseRejectionEvent`** interface represents events which are sent to the global script context when JavaScript Promises are rejected. These events are particularly useful for telemetry and debugging purposes.
   */
  constructor(type: string, eventInitDict: PromiseRejectionEventInit);
}
