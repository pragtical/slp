/**
 * The **`AudioDecoder`** interface of the WebCodecs API decodes chunks of audio. Available only in secure contexts.
 */
declare class AudioDecoder extends EventTarget {

  /**
   * The **`decodeQueueSize`** read-only property of the AudioDecoder interface returns the number of pending decode requests in the queue.
   */
  decodeQueueSize: number;

  /**
   * Assign a callback for the `dequeue` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/AudioDecoder/dequeue_event)
   */
  ondequeue: ((this: AudioDecoder, ev: Event) => any) | null;

  /**
   * The **`state`** read-only property of the AudioDecoder interface returns the current state of the underlying codec.
   */
  state: CodecState;

  /**
   * The **`close()`** method of the AudioDecoder interface ends all pending work and releases system resources.
   */
  close(): void;

  /**
   * The **`configure()`** method of the AudioDecoder interface enqueues a control message to configure the audio decoder for decoding chunks.
   */
  configure(config: AudioDecoderConfig): void;

  /**
   * The **`decode()`** method of the AudioDecoder interface enqueues a control message to decode a given chunk of audio.
   */
  decode(chunk: EncodedAudioChunk): void;

  /**
   * The **`flush()`** method of the AudioDecoder interface returns a Promise that resolves once all pending messages in the queue have been completed.
   */
  flush(): Promise<void>;

  /**
   * The **`reset()`** method of the AudioDecoder interface resets all states including configuration, control messages in the control message queue, and all pending callbacks.
   */
  reset(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: AudioDecoder, ev: AudioDecoderEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: AudioDecoder, ev: AudioDecoderEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `AudioDecoder`. Use it to inspect the instance API.
   */
  static prototype: AudioDecoder;

  /**
   * Construct an instance with `new AudioDecoder(init)`.
   *
   * The **`AudioDecoder`** interface of the WebCodecs API decodes chunks of audio. Available only in secure contexts.
   */
  constructor(init: AudioDecoderInit);

  /**
   * The **`isConfigSupported()`** static method of the AudioDecoder interface checks if the given config is supported (that is, if AudioDecoder objects can be successfully configured with the given config).
   */
  static isConfigSupported(config: AudioDecoderConfig): Promise<AudioDecoderSupport>;
}
