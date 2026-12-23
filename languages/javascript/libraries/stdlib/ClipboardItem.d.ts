/**
 * The **`ClipboardItem`** interface of the Clipboard API represents a single item format, used when reading or writing clipboard data using Clipboard.read() and Clipboard.write() respectively. Available only in secure contexts.
 */
declare class ClipboardItem {

  /**
   * The read-only **`presentationStyle`** property of the ClipboardItem interface returns a string indicating how an item should be presented.
   */
  presentationStyle: PresentationStyle;

  /**
   * The read-only **`types`** property of the ClipboardItem interface returns an Array of MIME types available within the ClipboardItem.
   */
  types: ReadonlyArray<string>;

  /**
   * The **`getType()`** method of the ClipboardItem interface returns a Promise that resolves with a Blob of the requested MIME type or an error if the MIME type is not found.
   */
  getType(type: string): Promise<Blob>;

  /**
   * Prototype shared by instances of `ClipboardItem`. Use it to inspect the instance API.
   */
  static prototype: ClipboardItem;

  /**
   * Construct an instance with `new ClipboardItem(items, options)`.
   *
   * The **`ClipboardItem`** interface of the Clipboard API represents a single item format, used when reading or writing clipboard data using Clipboard.read() and Clipboard.write() respectively. Available only in secure contexts.
   */
  constructor(items: Record<string, string | Blob | PromiseLike<string | Blob>>, options?: ClipboardItemOptions);

  /**
   * The **`supports()`** static method of the ClipboardItem interface returns true if the given MIME type is supported by the clipboard, and false otherwise.
   */
  static supports(type: string): boolean;
}
