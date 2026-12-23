/**
 * The **`ClipboardEvent`** interface of the Clipboard API represents events providing information related to modification of the clipboard, that is cut, copy, and paste events.
 */
declare class ClipboardEvent extends Event {

  /**
   * The **`clipboardData`** property of the ClipboardEvent interface holds a DataTransfer object, which can be used to:
   */
  clipboardData: DataTransfer | null;

  /**
   * Prototype shared by instances of `ClipboardEvent`. Use it to inspect the instance API.
   */
  static prototype: ClipboardEvent;

  /**
   * Construct an instance with `new ClipboardEvent(type, eventInitDict)`.
   *
   * The **`ClipboardEvent`** interface of the Clipboard API represents events providing information related to modification of the clipboard, that is cut, copy, and paste events.
   */
  constructor(type: string, eventInitDict?: ClipboardEventInit);
}
