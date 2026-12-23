/**
 * Pass an options object to `new DragEvent()`. Supported fields include `dataTransfer`.
 */
declare class DragEventInit extends MouseEventInit {

  /**
   * A `DataTransfer`. Defaults to `null`.
   */
  dataTransfer: DataTransfer | null;
}
