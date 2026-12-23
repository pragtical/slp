/**
 * Options for structured serialize. Pass to `structuredClone()` and `ServiceWorker.postMessage()`. Supported fields include `transfer`.
 */
declare class StructuredSerializeOptions {

  /**
   * Has the same meaning as the `transfer` parameter.
   */
  transfer: Transferable[];
}
