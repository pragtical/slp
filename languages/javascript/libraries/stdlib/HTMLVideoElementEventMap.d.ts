/**
 * Extends `HTMLMediaElementEventMap` with HTML video element event map behavior. Pass to `HTMLVideoElement.addEventListener()` and `HTMLVideoElement.removeEventListener()`.
 */
declare class HTMLVideoElementEventMap extends HTMLMediaElementEventMap {

  /**
   * The `enterpictureinpicture` event supplies a `PictureInPictureEvent` to a listener registered for this name.
   */
  enterpictureinpicture: PictureInPictureEvent;

  /**
   * The `leavepictureinpicture` event supplies a `PictureInPictureEvent` to a listener registered for this name.
   */
  leavepictureinpicture: PictureInPictureEvent;
}
