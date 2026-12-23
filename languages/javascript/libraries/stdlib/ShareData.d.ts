/**
 * Share data interface. Pass to `navigator.canShare()` and `navigator.share()`.
 */
declare class ShareData {

  /**
   * An array of `File` objects representing files to be shared.
   */
  files: File[];

  /**
   * A string representing text to be shared.
   */
  text: string;

  /**
   * A string representing the title to be shared.
   */
  title: string;

  /**
   * A string representing a URL to be shared.
   */
  url: string;
}
