/**
 * The **`AudioEncoder`** interface of the WebCodecs API encodes AudioData objects. Available only in secure contexts.
 */
declare class AudioEncoder extends EventTarget {

  /**
   * The **`encodeQueueSize`** read-only property of the AudioEncoder interface returns the number of pending encode requests in the queue.
   */
  encodeQueueSize: number;

  /**
   * Assign a callback for the `dequeue` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/AudioEncoder/dequeue_event)
   */
  ondequeue: ((this: AudioEncoder, ev: Event) => any) | null;

  /**
   * The **`state`** read-only property of the AudioEncoder interface returns the current state of the underlying codec.
   */
  state: CodecState;

  /**
   * The **`close()`** method of the AudioEncoder interface ends all pending work and releases system resources.
   */
  close(): void;

  /**
   * The **`configure()`** method of the AudioEncoder interface enqueues a control message to configure the audio encoder for encoding chunks.
   */
  configure(config: AudioEncoderConfig): void;

  /**
   * The **`encode()`** method of the AudioEncoder interface enqueues a control message to encode a given AudioData object.
   */
  encode(data: AudioData): void;

  /**
   * The **`flush()`** method of the AudioEncoder interface returns a Promise that resolves once all pending messages in the queue have been completed.
   */
  flush(): Promise<void>;

  /**
   * The **`reset()`** method of the AudioEncoder interface resets all states including configuration, control messages in the control message queue, and all pending callbacks.
   */
  reset(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: AudioEncoder, ev: AudioEncoderEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: AudioEncoder, ev: AudioEncoderEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `AudioEncoder`. Use it to inspect the instance API.
   */
  static prototype: AudioEncoder;

  /**
   * Construct an instance with `new AudioEncoder(init)`.
   *
   * The **`AudioEncoder`** interface of the WebCodecs API encodes AudioData objects. Available only in secure contexts.
   */
  constructor(init: AudioEncoderInit);

  /**
   * The **`isConfigSupported()`** static method of the AudioEncoder interface checks if the given config is supported (that is, if AudioEncoder objects can be successfully configured with the given config).
   */
  static isConfigSupported(config: AudioEncoderConfig): Promise<AudioEncoderSupport>;
}
