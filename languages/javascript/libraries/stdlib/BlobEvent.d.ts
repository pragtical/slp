/**
 * The **`BlobEvent`** interface of the MediaStream Recording API represents events associated with a Blob. These blobs are typically, but not necessarily, associated with media content.
 */
declare class BlobEvent extends Event {

  /**
   * The **`data`** read-only property of the BlobEvent interface represents a Blob associated with the event.
   */
  data: Blob;

  /**
   * The **`timecode`** read-only property of the BlobEvent interface indicates the difference between the timestamp of the first chunk of data, and the timestamp of the first chunk in the first BlobEvent produced by this recorder.
   */
  timecode: DOMHighResTimeStamp;

  /**
   * Prototype shared by instances of `BlobEvent`. Use it to inspect the instance API.
   */
  static prototype: BlobEvent;

  /**
   * Construct an instance with `new BlobEvent(type, eventInitDict)`.
   *
   * The **`BlobEvent`** interface of the MediaStream Recording API represents events associated with a Blob. These blobs are typically, but not necessarily, associated with media content.
   */
  constructor(type: string, eventInitDict: BlobEventInit);
}
