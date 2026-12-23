/**
 * Options for add event listener. Pass to `HTMLMetaElement.addEventListener()` and `MediaStream.addEventListener()`. Supported fields include `once`, `passive` and `signal`.
 */
declare class AddEventListenerOptions extends EventListenerOptions {

  /**
   * A boolean value indicating that the `listener`
   */
  once: boolean;

  /**
   * A boolean value that, if `true`, indicates that the function specified by `listener` will never call `preventDefault()`. If a passive listener calls `preventDefault()`, nothing will happen and a console warning may be generated.
   */
  passive: boolean;

  /**
   * An `AbortSignal`. The listener will be removed when the `abort()` method of the `AbortController` which owns the `AbortSignal` is called. If not specified, no `AbortSignal` is associated with the listener.
   */
  signal: AbortSignal;
}
