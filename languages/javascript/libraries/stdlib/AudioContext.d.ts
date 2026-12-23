/**
 * The **`AudioContext`** interface represents an audio-processing graph built from audio modules linked together, each represented by an AudioNode.
 */
declare class AudioContext extends BaseAudioContext {

  /**
   * The **`baseLatency`** read-only property of the AudioContext interface returns a double that represents the number of seconds of processing latency incurred by the AudioContext passing an audio buffer from the AudioDestinationNode — i.e., the end of the audio graph — into the host system's audio subsystem ready for playing.
   */
  baseLatency: number;

  /**
   * The **`outputLatency`** read-only property of the AudioContext Interface provides an estimation of the output latency of the current audio context.
   */
  outputLatency: number;

  /**
   * The **`close()`** method of the AudioContext Interface closes the audio context, releasing any system audio resources that it uses.
   */
  close(): Promise<void>;

  /**
   * The **`createMediaElementSource()`** method of the AudioContext Interface is used to create a new MediaElementAudioSourceNode object, given an existing HTML <audio> or <video> element, the audio from which can then be played and manipulated.
   */
  createMediaElementSource(mediaElement: HTMLMediaElement): MediaElementAudioSourceNode;

  /**
   * The **`createMediaStreamDestination()`** method of the AudioContext Interface is used to create a new MediaStreamAudioDestinationNode object associated with a WebRTC MediaStream representing an audio stream, which may be stored in a local file or sent to another computer.
   */
  createMediaStreamDestination(): MediaStreamAudioDestinationNode;

  /**
   * The **`createMediaStreamSource()`** method of the AudioContext Interface is used to create a new MediaStreamAudioSourceNode object, given a media stream (say, from a MediaDevices.getUserMedia instance), the audio from which can then be played and manipulated.
   */
  createMediaStreamSource(mediaStream: MediaStream): MediaStreamAudioSourceNode;

  /**
   * The **`getOutputTimestamp()`** method of the AudioContext interface returns a new AudioTimestamp object containing two audio timestamp values relating to the current audio context.
   */
  getOutputTimestamp(): AudioTimestamp;

  /**
   * The **`resume()`** method of the AudioContext interface resumes the progression of time in an audio context that has previously been suspended.
   */
  resume(): Promise<void>;

  /**
   * The **`suspend()`** method of the AudioContext Interface suspends the progression of time in the audio context, temporarily halting audio hardware access and reducing CPU/battery usage in the process — this is useful if you want an application to power down the audio hardware when it will not be using an audio context for a while.
   */
  suspend(): Promise<void>;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: AudioContext, ev: BaseAudioContextEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: AudioContext, ev: BaseAudioContextEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `AudioContext`. Use it to inspect the instance API.
   */
  static prototype: AudioContext;

  /**
   * Construct an instance with `new AudioContext(contextOptions)`.
   *
   * The **`AudioContext`** interface represents an audio-processing graph built from audio modules linked together, each represented by an AudioNode.
   */
  constructor(contextOptions?: AudioContextOptions);
}
