/**
 * The **`Clipboard`** interface of the Clipboard API provides read and write access to the contents of the system clipboard. This allows a web application to implement cut, copy, and paste features. Available only in secure contexts.
 */
declare class Clipboard extends EventTarget {

  /**
   * The **`read()`** method of the Clipboard interface requests a copy of the clipboard's contents, fulfilling the returned Promise with the data.
   */
  read(): Promise<ClipboardItems>;

  /**
   * The **`readText()`** method of the Clipboard interface returns a Promise which fulfills with a copy of the textual contents of the system clipboard.
   */
  readText(): Promise<string>;

  /**
   * The **`write()`** method of the Clipboard interface writes arbitrary ClipboardItem data such as images and text to the clipboard, fulfilling the returned Promise on completion. This can be used to implement cut and copy functionality.
   */
  write(data: ClipboardItems): Promise<void>;

  /**
   * The **`writeText()`** method of the Clipboard interface writes the specified text to the system clipboard, returning a Promise that is resolved once the system clipboard has been updated.
   */
  writeText(data: string): Promise<void>;

  /**
   * Prototype shared by instances of `Clipboard`. Use it to inspect the instance API.
   */
  static prototype: Clipboard;

  /**
   * Construct an instance with `new Clipboard()`.
   *
   * The **`Clipboard`** interface of the Clipboard API provides read and write access to the contents of the system clipboard. This allows a web application to implement cut, copy, and paste features. Available only in secure contexts.
   */
  constructor();
}
