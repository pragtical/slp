/**
 * The **`DataTransferItemList`** object is a list of DataTransferItem objects representing items being dragged. During a drag operation, each DragEvent has a dataTransfer property and that property is a DataTransferItemList.
 */
declare class DataTransferItemList {

  /**
   * The read-only **`length`** property of the DataTransferItemList interface returns the number of items currently in the drag item list.
   */
  length: number;

  /**
   * The **`DataTransferItemList.add()`** method creates a new DataTransferItem using the specified data and adds it to the drag data list. The item may be a File or a string of a given type. If the item is successfully added to the list, the newly-created DataTransferItem object is returned.
   */
  add(data: string, type: string): DataTransferItem | null;

  /**
   * The `add()` method of the `DataTransferItemList` interface creates a new `DataTransferItem` using the specified data and adds it to the drag data list. The item may be a `File` or a string of a given type. If the item is successfully added to the list, the newly-created `DataTransferItem` object is returned.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/DataTransferItemList/add)
   */
  add(data: File): DataTransferItem | null;

  /**
   * The DataTransferItemList method **`clear()`** removes all DataTransferItem objects from the drag data items list, leaving the list empty.
   */
  clear(): void;

  /**
   * The **`DataTransferItemList.remove()`** method removes the DataTransferItem at the specified index from the list. If the index is less than zero or greater than one less than the length of the list, the list will not be changed.
   */
  remove(index: number): void;

  /**
   * Prototype shared by instances of `DataTransferItemList`. Use it to inspect the instance API.
   */
  static prototype: DataTransferItemList;

  /**
   * Construct an instance with `new DataTransferItemList()`.
   *
   * The **`DataTransferItemList`** object is a list of DataTransferItem objects representing items being dragged. During a drag operation, each DragEvent has a dataTransfer property and that property is a DataTransferItemList.
   */
  constructor();
}
