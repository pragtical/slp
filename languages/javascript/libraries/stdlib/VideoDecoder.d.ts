/**
 * The **`VideoDecoder`** interface of the WebCodecs API decodes chunks of video. Available only in secure contexts.
 */
declare class VideoDecoder extends EventTarget {

  /**
   * The **`decodeQueueSize`** read-only property of the VideoDecoder interface returns the number of pending decode requests in the queue.
   */
  decodeQueueSize: number;

  /**
   * Assign a callback for the `dequeue` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/VideoDecoder/dequeue_event)
   */
  ondequeue: ((this: VideoDecoder, ev: Event) => any) | null;

  /**
   * The **`state`** property of the VideoDecoder interface returns the current state of the underlying codec.
   */
  state: CodecState;

  /**
   * The **`close()`** method of the VideoDecoder interface ends all pending work and releases system resources.
   */
  close(): void;

  /**
   * The **`configure()`** method of the VideoDecoder interface enqueues a control message to configure the video decoder for decoding chunks.
   */
  configure(config: VideoDecoderConfig): void;

  /**
   * The **`decode()`** method of the VideoDecoder interface enqueues a control message to decode a given chunk of video.
   */
  decode(chunk: EncodedVideoChunk): void;

  /**
   * The **`flush()`** method of the VideoDecoder interface returns a Promise that resolves once all pending messages in the queue have been completed.
   */
  flush(): Promise<void>;

  /**
   * The **`reset()`** method of the VideoDecoder interface resets all states including configuration, control messages in the control message queue, and all pending callbacks.
   */
  reset(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: VideoDecoder, ev: VideoDecoderEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: VideoDecoder, ev: VideoDecoderEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `VideoDecoder`. Use it to inspect the instance API.
   */
  static prototype: VideoDecoder;

  /**
   * Construct an instance with `new VideoDecoder(init)`.
   *
   * The **`VideoDecoder`** interface of the WebCodecs API decodes chunks of video. Available only in secure contexts.
   */
  constructor(init: VideoDecoderInit);

  /**
   * The **`isConfigSupported()`** static method of the VideoDecoder interface checks if the given config is supported (that is, if VideoDecoder objects can be successfully configured with the given config).
   */
  static isConfigSupported(config: VideoDecoderConfig): Promise<VideoDecoderSupport>;
}
