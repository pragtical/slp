/**
 * XML HTTP request event target event map interface. Pass to `XMLHttpRequestEventTarget.addEventListener()` and `XMLHttpRequestEventTarget.removeEventListener()`.
 */
declare class XMLHttpRequestEventTargetEventMap {

  /**
   * The `abort` event supplies a `ProgressEvent<XMLHttpRequestEventTarget>` to a listener registered for this name.
   */
  abort: ProgressEvent<XMLHttpRequestEventTarget>;

  /**
   * The `error` event supplies a `ProgressEvent<XMLHttpRequestEventTarget>` to a listener registered for this name.
   */
  error: ProgressEvent<XMLHttpRequestEventTarget>;

  /**
   * The `load` event supplies a `ProgressEvent<XMLHttpRequestEventTarget>` to a listener registered for this name.
   */
  load: ProgressEvent<XMLHttpRequestEventTarget>;

  /**
   * The `loadend` event supplies a `ProgressEvent<XMLHttpRequestEventTarget>` to a listener registered for this name.
   */
  loadend: ProgressEvent<XMLHttpRequestEventTarget>;

  /**
   * The `loadstart` event supplies a `ProgressEvent<XMLHttpRequestEventTarget>` to a listener registered for this name.
   */
  loadstart: ProgressEvent<XMLHttpRequestEventTarget>;

  /**
   * The `progress` event supplies a `ProgressEvent<XMLHttpRequestEventTarget>` to a listener registered for this name.
   */
  progress: ProgressEvent<XMLHttpRequestEventTarget>;

  /**
   * The `timeout` event supplies a `ProgressEvent<XMLHttpRequestEventTarget>` to a listener registered for this name.
   */
  timeout: ProgressEvent<XMLHttpRequestEventTarget>;
}
