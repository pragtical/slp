/**
 * Options for stream pipe. Pass to `ReadableStream.pipeThrough()` and `ReadableStream.pipeTo()`. Supported fields include `preventAbort`, `preventCancel`, `preventClose` and `signal`.
 */
declare class StreamPipeOptions {

  /**
   * If this is set to `true`, errors in the source `ReadableStream` will no longer abort the destination `WritableStream`.
   */
  preventAbort: boolean;

  /**
   * If this is set to `true`, errors in the destination `WritableStream` will no longer cancel the source `ReadableStream`.
   */
  preventCancel: boolean;

  /**
   * Pipes this readable stream to a given writable stream destination. The way in which the piping process behaves under various error conditions can be customized with a number of passed options. It returns a promise that fulfills when the piping process completes successfully, or rejects if any errors were encountered.
   */
  preventClose: boolean;

  /**
   * If set to an `AbortSignal` object, ongoing pipe operations can then be aborted via the corresponding `AbortController`.
   */
  signal: AbortSignal;
}
