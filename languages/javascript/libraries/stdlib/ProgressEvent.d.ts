/**
 * The **`ProgressEvent`** interface represents events that measure the progress of an underlying process, like an HTTP request (e.g., an XMLHttpRequest, or the loading of the underlying resource of an <img>, <audio>, <video>, <style> or <link>).
 */
declare class ProgressEvent extends Event {

  /**
   * The **`ProgressEvent.lengthComputable`** read-only property is a boolean flag indicating if the resource concerned by the ProgressEvent has a length that can be calculated. If not, the ProgressEvent.total property has no significant value.
   */
  lengthComputable: boolean;

  /**
   * The **`ProgressEvent.loaded`** read-only property is a number indicating the size of the data already transmitted or processed. The progress ratio can be calculated by dividing the value of this property by ProgressEvent.total.
   */
  loaded: number;

  /**
   * Target reported in `ProgressEvent`. Read it as `T | null`.
   */
  target: T | null;

  /**
   * The **`ProgressEvent.total`** read-only property is a number indicating the total size of the data being transmitted or processed.
   */
  total: number;

  /**
   * Prototype shared by instances of `ProgressEvent`. Use it to inspect the instance API.
   */
  static prototype: ProgressEvent;

  /**
   * Construct an instance with `new ProgressEvent(type, eventInitDict)`.
   *
   * The **`ProgressEvent`** interface represents events that measure the progress of an underlying process, like an HTTP request (e.g., an XMLHttpRequest, or the loading of the underlying resource of an <img>, <audio>, <video>, <style> or <link>).
   */
  constructor(type: string, eventInitDict?: ProgressEventInit);
}
