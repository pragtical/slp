/**
 * Pass an options object to `new ClipboardEvent()`. Supported fields include `clipboardData`.
 */
declare class ClipboardEventInit extends EventInit {

  /**
   * A `DataTransfer` object containing the data concerned by the clipboard event. It defaults to `null`.
   */
  clipboardData: DataTransfer | null;
}
