/**
 * The **`MediaSession`** interface of the Media Session API allows a web page to provide custom behaviors for standard media playback interactions, and to report metadata that can be sent by the user agent to the device or operating system for presentation in standardized user interface elements.
 */
declare class MediaSession {

  /**
   * The **`metadata`** property of the MediaSession interface contains a MediaMetadata object providing descriptive information about the currently playing media, or null if the metadata has not been set. This metadata is provided by the browser to the device for presentation in any standard media control user interface the device might offer.
   */
  metadata: MediaMetadata | null;

  /**
   * The **`playbackState`** property of the MediaSession interface indicates whether the current media session is playing or paused.
   */
  playbackState: MediaSessionPlaybackState;

  /**
   * The **`setActionHandler()`** method of the MediaSession interface sets a handler for a media session action. These actions let a web app receive notifications when the user engages a device's built-in physical or onscreen media controls, such as play, stop, or seek buttons.
   */
  setActionHandler(action: MediaSessionAction, handler: MediaSessionActionHandler | null): void;

  /**
   * The **`setCameraActive()`** method of the MediaSession interface is used to indicate to the user agent whether the user's camera is considered to be active.
   */
  setCameraActive(active: boolean): Promise<void>;

  /**
   * The **`setMicrophoneActive()`** method of the MediaSession interface is used to indicate to the user agent whether the user's microphone is considered to be currently muted.
   */
  setMicrophoneActive(active: boolean): Promise<void>;

  /**
   * The **`setPositionState()`** method of the MediaSession interface is used to update the current document's media playback position and speed for presentation by user's device in any kind of interface that provides details about ongoing media. This can be particularly useful if your code implements a player for type of media not directly supported by the browser.
   */
  setPositionState(state?: MediaPositionState): void;

  /**
   * Prototype shared by instances of `MediaSession`. Use it to inspect the instance API.
   */
  static prototype: MediaSession;

  /**
   * Construct an instance with `new MediaSession()`.
   *
   * The **`MediaSession`** interface of the Media Session API allows a web page to provide custom behaviors for standard media playback interactions, and to report metadata that can be sent by the user agent to the device or operating system for presentation in standardized user interface elements.
   */
  constructor();
}
