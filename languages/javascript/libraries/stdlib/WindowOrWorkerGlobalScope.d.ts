/**
 * Window or worker global scope interface. Members include `caches`, `crossOriginIsolated`, `crypto` and `indexedDB`.
 */
declare class WindowOrWorkerGlobalScope {

  /**
   * Available only in secure contexts.
   */
  caches: CacheStorage;

  /**
   * The `crossOriginIsolated` read-only property of the `Window` interface returns a boolean value that indicates whether the document is cross-origin isolated.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/crossOriginIsolated)
   */
  crossOriginIsolated: boolean;

  /**
   * The `crypto` read-only property of the `Window` interface returns the `Crypto` object for this window's scope. This object gives web pages access to certain cryptographic related services.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/crypto)
   */
  crypto: Crypto;

  /**
   * The `indexedDB` read-only property of the `Window` interface provides a mechanism for applications to asynchronously access the capabilities of indexed databases.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/indexedDB)
   */
  indexedDB: IDBFactory;

  /**
   * The `isSecureContext` read-only property of the `Window` interface returns a boolean indicating whether the current context is secure (`true`) or not (`false`).
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/isSecureContext)
   */
  isSecureContext: boolean;

  /**
   * The `origin` read-only property of the `Window` interface returns the origin of the global scope, serialized as a string.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/origin)
   */
  origin: string;

  /**
   * The `performance` read-only property of the `Window` interface returns a `Performance` object, which can be used to gather performance information about code running in the window's scope.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/performance)
   */
  performance: Performance;

  /**
   * The `scheduler` read-only property of the `Window` interface is the entry point for using the Prioritized Task Scheduling API.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/scheduler)
   */
  scheduler: Scheduler;

  /**
   * The `atob()` method of the `Window` interface decodes a string of data which has been encoded using `Base64` encoding. You can use the `Window.btoa()` method to encode and transmit data which may otherwise cause communication problems, then transmit it and use the `atob()` method to decode the data again. For example, you can encode, transmit, and decode control characters such as `ASCII` values 0 through 31.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/atob)
   */
  atob(data: string): string;

  /**
   * The `btoa()` method of the `Window` interface creates a `Base64`-encoded `ASCII` string from a _binary string_ (i.e., a string in which each character in the string is treated as a byte of binary data).
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/btoa)
   */
  btoa(data: string): string;

  /**
   * The `clearInterval()` method of the `Window` interface cancels a timed, repeating action which was previously established by a call to `setInterval()`. If the parameter provided does not identify a previously established action, this method does nothing.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/clearInterval)
   */
  clearInterval(id: number | undefined): void;

  /**
   * The `clearTimeout()` method of the `Window` interface cancels a timeout previously established by calling `Window.setTimeout()`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/clearTimeout)
   */
  clearTimeout(id: number | undefined): void;

  /**
   * The `createImageBitmap()` method of the `Window` interface creates a bitmap from a given source, optionally cropped to contain only a portion of that source. It accepts a variety of different image sources, and returns a `Promise` which resolves to an `ImageBitmap`.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/createImageBitmap)
   */
  createImageBitmap(image: ImageBitmapSource, options?: ImageBitmapOptions): Promise<ImageBitmap>;

  /**
   * The `createImageBitmap()` method of the `Window` interface creates a bitmap from a given source, optionally cropped to contain only a portion of that source. It accepts a variety of different image sources, and returns a `Promise` which resolves to an `ImageBitmap`. [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/createImageBitmap)
   */
  createImageBitmap(image: ImageBitmapSource, sx: number, sy: number, sw: number, sh: number, options?: ImageBitmapOptions): Promise<ImageBitmap>;

  /**
   * The `fetch()` method of the `Window` interface starts the process of fetching a resource from the network, returning a promise that is fulfilled once the response is available.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/fetch)
   */
  fetch(input: RequestInfo | URL, init?: RequestInit): Promise<Response>;

  /**
   * The `queueMicrotask()` method of the `Window` interface queues a microtask to be executed at a safe time prior to control returning to the browser's event loop.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/queueMicrotask)
   */
  queueMicrotask(callback: VoidFunction): void;

  /**
   * The `reportError()` method of the `Window` interface may be used to report errors to the console or event handlers of global scopes, emulating an uncaught JavaScript exception.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/reportError)
   */
  reportError(e: any): void;

  /**
   * The `setInterval()` method of the `Window` interface repeatedly calls a function or executes a code snippet, with a fixed time delay between each call.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/setInterval)
   */
  setInterval(handler: TimerHandler, timeout?: number, ...arguments: any[]): number;

  /**
   * The `setTimeout()` method of the `Window` interface sets a timer which executes a function or specified piece of code once the timer expires.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/setTimeout)
   */
  setTimeout(handler: TimerHandler, timeout?: number, ...arguments: any[]): number;

  /**
   * The `structuredClone()` method of the `Window` interface creates a deep clone of a value using the structured clone algorithm.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/structuredClone)
   */
  structuredClone(value: T, options?: StructuredSerializeOptions): T;
}
