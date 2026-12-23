/**
 * The **`VideoEncoder`** interface of the WebCodecs API encodes VideoFrame objects into EncodedVideoChunks. Available only in secure contexts.
 */
declare class VideoEncoder extends EventTarget {

  /**
   * The **`encodeQueueSize`** read-only property of the VideoEncoder interface returns the number of pending encode requests in the queue.
   */
  encodeQueueSize: number;

  /**
   * Assign a callback for the `dequeue` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/VideoEncoder/dequeue_event)
   */
  ondequeue: ((this: VideoEncoder, ev: Event) => any) | null;

  /**
   * The **`state`** read-only property of the VideoEncoder interface returns the current state of the underlying codec.
   */
  state: CodecState;

  /**
   * The **`close()`** method of the VideoEncoder interface ends all pending work and releases system resources.
   */
  close(): void;

  /**
   * The **`configure()`** method of the VideoEncoder interface changes the state of the encoder to "configured" and asynchronously prepares the encoder to accept VideoEncoders for encoding with the specified parameters. If the encoder doesn't support the specified parameters or can't be initialized for other reasons an error will be reported via the error callback provided to the VideoEncoder constructor.
   */
  configure(config: VideoEncoderConfig): void;

  /**
   * The **`encode()`** method of the VideoEncoder interface asynchronously encodes a VideoFrame. Encoded data (EncodedVideoChunk) or an error will eventually be returned via the callbacks provided to the VideoEncoder constructor.
   */
  encode(frame: VideoFrame, options?: VideoEncoderEncodeOptions): void;

  /**
   * The **`flush()`** method of the VideoEncoder interface forces all pending encodes to complete.
   */
  flush(): Promise<void>;

  /**
   * The **`reset()`** method of the VideoEncoder interface synchronously cancels all pending encodes and callbacks, frees all underlying resources and sets the state to "unconfigured". After calling reset(), configure() must be called before resuming encode() calls.
   */
  reset(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: VideoEncoder, ev: VideoEncoderEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: VideoEncoder, ev: VideoEncoderEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `VideoEncoder`. Use it to inspect the instance API.
   */
  static prototype: VideoEncoder;

  /**
   * Construct an instance with `new VideoEncoder(init)`.
   *
   * The **`VideoEncoder`** interface of the WebCodecs API encodes VideoFrame objects into EncodedVideoChunks. Available only in secure contexts.
   */
  constructor(init: VideoEncoderInit);

  /**
   * The **`isConfigSupported()`** static method of the VideoEncoder interface checks if VideoEncoder can be successfully configured with the given config.
   */
  static isConfigSupported(config: VideoEncoderConfig): Promise<VideoEncoderSupport>;
}
