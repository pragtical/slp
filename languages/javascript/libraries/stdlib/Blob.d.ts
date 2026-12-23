/**
 * The **`Blob`** interface represents a blob, which is a file-like object of immutable, raw data; they can be read as text or binary data, or converted into a ReadableStream so its methods can be used for processing the data.
 */
declare class Blob {

  /**
   * The **`size`** read-only property of the Blob interface returns the size of the Blob or File in bytes.
   */
  size: number;

  /**
   * The **`type`** read-only property of the Blob interface returns the MIME type of the file.
   */
  type: string;

  /**
   * The **`arrayBuffer()`** method of the Blob interface returns a Promise that resolves with the contents of the blob as binary data contained in an ArrayBuffer.
   */
  arrayBuffer(): Promise<ArrayBuffer>;

  /**
   * The **`bytes()`** method of the Blob interface returns a Promise that resolves with a Uint8Array containing the contents of the blob as an array of bytes.
   */
  bytes(): Promise<Uint8Array<ArrayBuffer>>;

  /**
   * The **`slice()`** method of the Blob interface creates and returns a new Blob object which contains data from a subset of the blob on which it's called.
   */
  slice(start?: number, end?: number, contentType?: string): Blob;

  /**
   * The **`stream()`** method of the Blob interface returns a ReadableStream which upon reading returns the data contained within the Blob.
   */
  stream(): ReadableStream<Uint8Array<ArrayBuffer>>;

  /**
   * The **`text()`** method of the Blob interface returns a Promise that resolves with a string containing the contents of the blob, interpreted as UTF-8.
   */
  text(): Promise<string>;

  /**
   * Prototype shared by instances of `Blob`. Use it to inspect the instance API.
   */
  static prototype: Blob;

  /**
   * Construct an instance with `new Blob(blobParts, options)`.
   *
   * The **`Blob`** interface represents a blob, which is a file-like object of immutable, raw data; they can be read as text or binary data, or converted into a ReadableStream so its methods can be used for processing the data.
   */
  constructor(blobParts?: BlobPart[], options?: BlobPropertyBag);
}
