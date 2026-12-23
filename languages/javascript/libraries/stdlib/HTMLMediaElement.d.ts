/**
 * The **`HTMLMediaElement`** interface adds to HTMLElement the properties and methods needed to support basic media-related capabilities that are common to audio and video.
 */
declare class HTMLMediaElement extends HTMLElement {

  /**
   * The **`HTMLMediaElement.autoplay`** property reflects the autoplay HTML attribute, indicating whether playback should automatically begin as soon as enough media is available to do so without interruption.
   */
  autoplay: boolean;

  /**
   * The **`buffered`** read-only property of HTMLMediaElement objects returns a new static normalized TimeRanges object that represents the ranges of the media resource, if any, that the user agent has buffered at the moment the buffered property is accessed.
   */
  buffered: TimeRanges;

  /**
   * The **`HTMLMediaElement.controls`** property reflects the controls HTML attribute, which controls whether user interface controls for playing the media item will be displayed.
   */
  controls: boolean;

  /**
   * The **`HTMLMediaElement.crossOrigin`** property is the CORS setting for this media element. See CORS settings attributes for details.
   */
  crossOrigin: string | null;

  /**
   * The **`HTMLMediaElement.currentSrc`** property contains the absolute URL of the chosen media resource. This could happen, for example, if the web server selects a media file based on the resolution of the user's display. The value is an empty string if the networkState property is EMPTY.
   */
  currentSrc: string;

  /**
   * The HTMLMediaElement interface's **`currentTime`** property specifies the current playback time in seconds.
   */
  currentTime: number;

  /**
   * The **`HTMLMediaElement.defaultMuted`** property reflects the muted HTML attribute, which indicates whether the media element's audio output should be muted by default. This property has no dynamic effect. To mute and unmute the audio output, use the muted property.
   */
  defaultMuted: boolean;

  /**
   * The **`HTMLMediaElement.defaultPlaybackRate`** property indicates the default playback rate for the media.
   */
  defaultPlaybackRate: number;

  /**
   * The **`disableRemotePlayback`** property of the HTMLMediaElement interface determines whether the media element is allowed to have a remote playback UI.
   */
  disableRemotePlayback: boolean;

  /**
   * The read-only HTMLMediaElement property **`duration`** indicates the length of the element's media in seconds.
   */
  duration: number;

  /**
   * The **`HTMLMediaElement.ended`** property indicates whether the media element has ended playback.
   */
  ended: boolean;

  /**
   * The **`HTMLMediaElement.error`** property is the MediaError object for the most recent error, or null if there has not been an error. When an error event is received by the element, you can determine details about what happened by examining this object.
   */
  error: MediaError | null;

  /**
   * The **`HTMLMediaElement.loop`** property reflects the loop HTML attribute, which controls whether the media element should start over when it reaches the end.
   */
  loop: boolean;

  /**
   * The read-only **`HTMLMediaElement.mediaKeys`** property returns a MediaKeys object, that is a set of keys that the element can use for decryption of media data during playback. Available only in secure contexts.
   */
  mediaKeys: MediaKeys | null;

  /**
   * The **`HTMLMediaElement.muted`** property indicates whether the media element is muted.
   */
  muted: boolean;

  /**
   * The **`HTMLMediaElement.networkState`** property indicates the current state of the fetching of media over the network.
   */
  networkState: number;

  /**
   * Assign a callback for the `encrypted` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/encrypted_event)
   */
  onencrypted: ((this: HTMLMediaElement, ev: MediaEncryptedEvent) => any) | null;

  /**
   * Assign a callback for the `waitingforkey` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/waitingforkey_event)
   */
  onwaitingforkey: ((this: HTMLMediaElement, ev: Event) => any) | null;

  /**
   * The read-only **`HTMLMediaElement.paused`** property tells whether the media element is paused.
   */
  paused: boolean;

  /**
   * The **`HTMLMediaElement.playbackRate`** property sets the rate at which the media is being played back. This is used to implement user controls for fast forward, slow motion, and so forth. The normal playback rate is multiplied by this value to obtain the current rate, so a value of 1.0 indicates normal speed.
   */
  playbackRate: number;

  /**
   * The **`played`** read-only property of the HTMLMediaElement interface indicates the time ranges the resource, an <audio> or <video> media file, has played. It returns a new TimeRanges object that contains the ranges of the media source that the browser has played, if any, at the time the attribute is evaluated.
   */
  played: TimeRanges;

  /**
   * The **`preload`** property of the HTMLMediaElement interface is a string that provides a hint to the browser about what the author thinks will lead to the best user experience.
   */
  preload: "none" | "metadata" | "auto" | "";

  /**
   * The **`HTMLMediaElement.preservesPitch`** property determines whether or not the browser should adjust the pitch of the audio to compensate for changes to the playback rate made by setting HTMLMediaElement.playbackRate.
   */
  preservesPitch: boolean;

  /**
   * The **`HTMLMediaElement.readyState`** property indicates the readiness state of the media.
   */
  readyState: number;

  /**
   * The **`remote`** read-only property of the HTMLMediaElement interface returns the RemotePlayback object associated with the media element. The RemotePlayback object allow the control of remote devices playing the media.
   */
  remote: RemotePlayback;

  /**
   * The **`seekable`** read-only property of HTMLMediaElement objects returns a new static normalized TimeRanges object that represents the ranges of the media resource, if any, that the user agent is able to seek to at the time seekable property is accessed.
   */
  seekable: TimeRanges;

  /**
   * The **`seeking`** read-only property of the HTMLMediaElement interface is a Boolean indicating whether the resource, the <audio> or <video>, is in the process of seeking to a new position.
   */
  seeking: boolean;

  /**
   * The **`sinkId`** read-only property of the HTMLMediaElement interface returns a string that is the unique ID of the device to be used for playing audio output. Available only in secure contexts.
   */
  sinkId: string;

  /**
   * The **`HTMLMediaElement.src`** property reflects the value of the HTML media element's src attribute, which indicates the URL of a media resource to use in the element.
   */
  src: string;

  /**
   * The **`srcObject`** property of the HTMLMediaElement interface sets or returns the object which serves as the source of the media associated with the HTMLMediaElement, or null if not assigned.
   */
  srcObject: MediaProvider | null;

  /**
   * The read-only **`textTracks`** property on HTMLMediaElement objects returns a TextTrackList object listing all of the TextTrack objects representing the media element's text tracks, in the same order as in the list of text tracks.
   */
  textTracks: TextTrackList;

  /**
   * The **`HTMLMediaElement.volume`** property sets the volume at which the media will be played.
   */
  volume: number;

  /**
   * The **`addTextTrack()`** method of the HTMLMediaElement interface creates a new TextTrack object and adds it to the media element. It fires an addtrack event on this media element's textTracks. This method can't be used on a TextTrackList interface, only an HTMLMediaElement.
   */
  addTextTrack(kind: TextTrackKind, label?: string, language?: string): TextTrack;

  /**
   * The HTMLMediaElement method **`canPlayType()`** reports how likely it is that the current browser will be able to play media of a given MIME type.
   */
  canPlayType(type: string): CanPlayTypeResult;

  /**
   * The **`HTMLMediaElement.fastSeek()`** method quickly seeks the media to the new time with precision tradeoff.
   */
  fastSeek(time: number): void;

  /**
   * The HTMLMediaElement method **`load()`** resets the media element to its initial state and begins the process of selecting a media source and loading the media in preparation for playback to begin at the beginning.
   */
  load(): void;

  /**
   * The **`HTMLMediaElement.pause()`** method will pause playback of the media, if the media is already in a paused state this method will have no effect.
   */
  pause(): void;

  /**
   * The HTMLMediaElement **`play()`** method attempts to begin playback of the media. It returns a Promise which is resolved when playback has been successfully started.
   */
  play(): Promise<void>;

  /**
   * The **`setMediaKeys()`** method of the HTMLMediaElement interface sets the MediaKeys that will be used to decrypt media during playback. Available only in secure contexts.
   */
  setMediaKeys(mediaKeys: MediaKeys | null): Promise<void>;

  /**
   * The **`setSinkId()`** method of the HTMLMediaElement interface sets the ID of the audio device to use for output and returns a Promise. Available only in secure contexts.
   */
  setSinkId(sinkId: string): Promise<void>;

  /**
   * Named value for empty on `HTMLMediaElement`. Compare against `HTMLMediaElement.NETWORK_EMPTY` to avoid depending on the numeric code.
   */
  NETWORK_EMPTY: 0;

  /**
   * Named value for idle on `HTMLMediaElement`. Compare against `HTMLMediaElement.NETWORK_IDLE` to avoid depending on the numeric code.
   */
  NETWORK_IDLE: 1;

  /**
   * Named value for loading on `HTMLMediaElement`. Compare against `HTMLMediaElement.NETWORK_LOADING` to avoid depending on the numeric code.
   */
  NETWORK_LOADING: 2;

  /**
   * Named value for no source on `HTMLMediaElement`. Compare against `HTMLMediaElement.NETWORK_NO_SOURCE` to avoid depending on the numeric code.
   */
  NETWORK_NO_SOURCE: 3;

  /**
   * Named value for nothing on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_NOTHING` to avoid depending on the numeric code.
   */
  HAVE_NOTHING: 0;

  /**
   * Named value for metadata on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_METADATA` to avoid depending on the numeric code.
   */
  HAVE_METADATA: 1;

  /**
   * Named value for current data on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_CURRENT_DATA` to avoid depending on the numeric code.
   */
  HAVE_CURRENT_DATA: 2;

  /**
   * Named value for future data on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_FUTURE_DATA` to avoid depending on the numeric code.
   */
  HAVE_FUTURE_DATA: 3;

  /**
   * Named value for enough data on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_ENOUGH_DATA` to avoid depending on the numeric code.
   */
  HAVE_ENOUGH_DATA: 4;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLMediaElement, ev: HTMLMediaElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLMediaElement, ev: HTMLMediaElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLMediaElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLMediaElement;

  /**
   * Construct an instance with `new HTMLMediaElement()`.
   *
   * The **`HTMLMediaElement`** interface adds to HTMLElement the properties and methods needed to support basic media-related capabilities that are common to audio and video.
   */
  constructor();

  /**
   * Named value for empty on `HTMLMediaElement`. Compare against `HTMLMediaElement.NETWORK_EMPTY` to avoid depending on the numeric code.
   */
  static NETWORK_EMPTY: 0;

  /**
   * Named value for idle on `HTMLMediaElement`. Compare against `HTMLMediaElement.NETWORK_IDLE` to avoid depending on the numeric code.
   */
  static NETWORK_IDLE: 1;

  /**
   * Named value for loading on `HTMLMediaElement`. Compare against `HTMLMediaElement.NETWORK_LOADING` to avoid depending on the numeric code.
   */
  static NETWORK_LOADING: 2;

  /**
   * Named value for no source on `HTMLMediaElement`. Compare against `HTMLMediaElement.NETWORK_NO_SOURCE` to avoid depending on the numeric code.
   */
  static NETWORK_NO_SOURCE: 3;

  /**
   * Named value for nothing on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_NOTHING` to avoid depending on the numeric code.
   */
  static HAVE_NOTHING: 0;

  /**
   * Named value for metadata on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_METADATA` to avoid depending on the numeric code.
   */
  static HAVE_METADATA: 1;

  /**
   * Named value for current data on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_CURRENT_DATA` to avoid depending on the numeric code.
   */
  static HAVE_CURRENT_DATA: 2;

  /**
   * Named value for future data on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_FUTURE_DATA` to avoid depending on the numeric code.
   */
  static HAVE_FUTURE_DATA: 3;

  /**
   * Named value for enough data on `HTMLMediaElement`. Compare against `HTMLMediaElement.HAVE_ENOUGH_DATA` to avoid depending on the numeric code.
   */
  static HAVE_ENOUGH_DATA: 4;
}
