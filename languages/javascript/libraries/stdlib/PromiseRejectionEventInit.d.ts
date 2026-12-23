/**
 * Pass an options object to `new PromiseRejectionEvent()`. Include `promise`.
 */
declare class PromiseRejectionEventInit extends EventInit {

  /**
   * The `Promise` that was rejected.
   */
  promise: Promise<any>;

  /**
   * Any value or `Object` which represents the reason the promise was
   */
  reason: any;
}
