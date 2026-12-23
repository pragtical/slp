/**
 * The **`MediaRecorder`** interface of the MediaStream Recording API provides functionality to easily record media. It is created using the MediaRecorder() constructor.
 */
declare class MediaRecorder extends EventTarget {

  /**
   * The **`audioBitsPerSecond`** read-only property of the MediaRecorder interface returns the audio encoding bit rate in use.
   */
  audioBitsPerSecond: number;

  /**
   * The **`mimeType`** read-only property of the MediaRecorder interface returns the MIME media type that was specified when creating the MediaRecorder object, or, if none was specified, which was chosen by the browser. This is the file format of the file that would result from writing all of the recorded data to disk.
   */
  mimeType: string;

  /**
   * Assign a callback for the `dataavailable` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaRecorder/dataavailable_event)
   */
  ondataavailable: ((this: MediaRecorder, ev: BlobEvent) => any) | null;

  /**
   * Assign a callback for the `error` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaRecorder/error_event)
   */
  onerror: ((this: MediaRecorder, ev: ErrorEvent) => any) | null;

  /**
   * Assign a callback for the `pause` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaRecorder/pause_event)
   */
  onpause: ((this: MediaRecorder, ev: Event) => any) | null;

  /**
   * Assign a callback for the `resume` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaRecorder/resume_event)
   */
  onresume: ((this: MediaRecorder, ev: Event) => any) | null;

  /**
   * Assign a callback for the `start` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaRecorder/start_event)
   */
  onstart: ((this: MediaRecorder, ev: Event) => any) | null;

  /**
   * Assign a callback for the `stop` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/MediaRecorder/stop_event)
   */
  onstop: ((this: MediaRecorder, ev: Event) => any) | null;

  /**
   * The **`state`** read-only property of the MediaRecorder interface returns the current state of the current MediaRecorder object.
   */
  state: RecordingState;

  /**
   * The **`stream`** read-only property of the MediaRecorder interface returns the stream that was passed into the MediaRecorder() constructor when the MediaRecorder was created.
   */
  stream: MediaStream;

  /**
   * The **`videoBitsPerSecond`** read-only property of the MediaRecorder interface returns the video encoding bit rate in use.
   */
  videoBitsPerSecond: number;

  /**
   * The **`pause()`** method of the MediaRecorder interface is used to pause recording of media streams.
   */
  pause(): void;

  /**
   * The **`requestData()`** method of the MediaRecorder interface is used to raise a dataavailable event containing a Blob object of the captured media as it was when the method was called. This can then be grabbed and manipulated as you wish.
   */
  requestData(): void;

  /**
   * The **`resume()`** method of the MediaRecorder interface is used to resume media recording when it has been previously paused.
   */
  resume(): void;

  /**
   * The **`start()`** method of the MediaRecorder interface begins recording media into one or more Blob objects.
   */
  start(timeslice?: number): void;

  /**
   * The **`stop()`** method of the MediaRecorder interface is used to stop media capture.
   */
  stop(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: MediaRecorder, ev: MediaRecorderEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: MediaRecorder, ev: MediaRecorderEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `MediaRecorder`. Use it to inspect the instance API.
   */
  static prototype: MediaRecorder;

  /**
   * Construct an instance with `new MediaRecorder(stream, options)`.
   *
   * The **`MediaRecorder`** interface of the MediaStream Recording API provides functionality to easily record media. It is created using the MediaRecorder() constructor.
   */
  constructor(stream: MediaStream, options?: MediaRecorderOptions);

  /**
   * The **`isTypeSupported()`** static method of the MediaRecorder interface returns a Boolean which is true if the MIME media type specified is one the user agent should be able to successfully record.
   */
  static isTypeSupported(type: string): boolean;
}
