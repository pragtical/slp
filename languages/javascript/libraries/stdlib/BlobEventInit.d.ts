/**
 * Pass an options object to `new BlobEvent()`. Include `data`.
 */
declare class BlobEventInit extends EventInit {

  /**
   * The `Blob` associated with the event.
   */
  data: Blob;

  /**
   * A `DOMHighResTimeStamp` to be used in initializing the blob event.
   */
  timecode: DOMHighResTimeStamp;
}
