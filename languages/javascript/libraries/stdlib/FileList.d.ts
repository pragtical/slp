/**
 * The **`FileList`** interface represents an object of this type returned by the files property of the HTML <input> element; this lets you access the list of files selected with the <input type="file"> element. It's also used for a list of files dropped into web content when using the drag and drop API; see the DataTransfer object for details on this usage.
 */
declare class FileList {

  /**
   * The **`length`** read-only property of the FileList interface returns the number of files in the FileList.
   */
  length: number;

  /**
   * The **`item()`** method of the FileList interface returns a File object representing the file at the specified index in the file list.
   */
  item(index: number): File | null;

  /**
   * Prototype shared by instances of `FileList`. Use it to inspect the instance API.
   */
  static prototype: FileList;

  /**
   * Construct an instance with `new FileList()`.
   *
   * The **`FileList`** interface represents an object of this type returned by the files property of the HTML <input> element; this lets you access the list of files selected with the <input type="file"> element. It's also used for a list of files dropped into web content when using the drag and drop API; see the DataTransfer object for details on this usage.
   */
  constructor();
}
