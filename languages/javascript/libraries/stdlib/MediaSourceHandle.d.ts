/**
 * The **`MediaSourceHandle`** interface of the Media Source Extensions API is a proxy for a MediaSource that can be transferred from a dedicated worker back to the main thread and attached to a media element via its HTMLMediaElement.srcObject property. MediaSource objects are not transferable because they are event targets, hence the need for MediaSourceHandles.
 */
declare class MediaSourceHandle {

  /**
   * Prototype shared by instances of `MediaSourceHandle`. Use it to inspect the instance API.
   */
  static prototype: MediaSourceHandle;

  /**
   * Construct an instance with `new MediaSourceHandle()`.
   *
   * The **`MediaSourceHandle`** interface of the Media Source Extensions API is a proxy for a MediaSource that can be transferred from a dedicated worker back to the main thread and attached to a media element via its HTMLMediaElement.srcObject property. MediaSource objects are not transferable because they are event targets, hence the need for MediaSourceHandles.
   */
  constructor();
}
