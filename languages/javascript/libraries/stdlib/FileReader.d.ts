/**
 * The **`FileReader`** interface lets web applications asynchronously read the contents of files (or raw data buffers) stored on the user's computer, using File or Blob objects to specify the file or data to read.
 */
declare class FileReader extends EventTarget {

  /**
   * The **`error`** read-only property of the FileReader interface returns the error that occurred while reading the file.
   */
  error: DOMException | null;

  /**
   * Assign a callback for the `abort` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/FileReader/abort_event)
   */
  onabort: ((this: FileReader, ev: ProgressEvent<FileReader>) => any) | null;

  /**
   * Assign a callback for the `error` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/FileReader/error_event)
   */
  onerror: ((this: FileReader, ev: ProgressEvent<FileReader>) => any) | null;

  /**
   * Assign a callback for the `load` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/FileReader/load_event)
   */
  onload: ((this: FileReader, ev: ProgressEvent<FileReader>) => any) | null;

  /**
   * Assign a callback for the `loadend` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/FileReader/loadend_event)
   */
  onloadend: ((this: FileReader, ev: ProgressEvent<FileReader>) => any) | null;

  /**
   * Assign a callback for the `loadstart` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/FileReader/loadstart_event)
   */
  onloadstart: ((this: FileReader, ev: ProgressEvent<FileReader>) => any) | null;

  /**
   * Assign a callback for the `progress` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/FileReader/progress_event)
   */
  onprogress: ((this: FileReader, ev: ProgressEvent<FileReader>) => any) | null;

  /**
   * The **`readyState`** read-only property of the FileReader interface provides the current state of the reading operation. This will be one of the states: EMPTY, LOADING, or DONE.
   */
  readyState: 0 | 1 | 2;

  /**
   * The **`result`** read-only property of the FileReader interface returns the file's contents. This property is only valid after the read operation is complete, and the format of the data depends on which of the methods was used to initiate the read operation.
   */
  result: string | ArrayBuffer | null;

  /**
   * The **`abort()`** method of the FileReader interface aborts the read operation. Upon return, the readyState will be DONE.
   */
  abort(): void;

  /**
   * The **`readAsArrayBuffer()`** method of the FileReader interface is used to start reading the contents of a specified Blob or File. When the read operation is finished, the readyState property becomes DONE, and the loadend event is triggered. At that time, the result property contains an ArrayBuffer representing the file's data.
   */
  readAsArrayBuffer(blob: Blob): void;

  /**
   * The **`readAsBinaryString()`** method of the FileReader interface is used to start reading the contents of the specified Blob or File. When the read operation is finished, the readyState property becomes DONE, and the loadend event is triggered. At that time, the result property contains the raw binary data from the file.
   */
  readAsBinaryString(blob: Blob): void;

  /**
   * The **`readAsDataURL()`** method of the FileReader interface is used to read the contents of the specified Blob or File. When the read operation is finished, the readyState property becomes DONE, and the loadend event is triggered. At that time, the result attribute contains the data as a data: URL representing the file's data as a base64 encoded string.
   */
  readAsDataURL(blob: Blob): void;

  /**
   * The **`readAsText()`** method of the FileReader interface is used to read the contents of the specified Blob or File. When the read operation is complete, the readyState property is changed to DONE, the loadend event is triggered, and the result property contains the contents of the file as a text string.
   */
  readAsText(blob: Blob, encoding?: string): void;

  /**
   * Named value for empty on `FileReader`. Compare against `FileReader.EMPTY` to avoid depending on the numeric code.
   */
  EMPTY: 0;

  /**
   * Named value for loading on `FileReader`. Compare against `FileReader.LOADING` to avoid depending on the numeric code.
   */
  LOADING: 1;

  /**
   * Named value for done on `FileReader`. Compare against `FileReader.DONE` to avoid depending on the numeric code.
   */
  DONE: 2;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: FileReader, ev: FileReaderEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: FileReader, ev: FileReaderEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `FileReader`. Use it to inspect the instance API.
   */
  static prototype: FileReader;

  /**
   * Construct an instance with `new FileReader()`.
   *
   * The **`FileReader`** interface lets web applications asynchronously read the contents of files (or raw data buffers) stored on the user's computer, using File or Blob objects to specify the file or data to read.
   */
  constructor();

  /**
   * Named value for empty on `FileReader`. Compare against `FileReader.EMPTY` to avoid depending on the numeric code.
   */
  static EMPTY: 0;

  /**
   * Named value for loading on `FileReader`. Compare against `FileReader.LOADING` to avoid depending on the numeric code.
   */
  static LOADING: 1;

  /**
   * Named value for done on `FileReader`. Compare against `FileReader.DONE` to avoid depending on the numeric code.
   */
  static DONE: 2;
}
