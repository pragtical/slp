/**
 * The **`StorageManager`** interface of the Storage API provides an interface for managing persistence permissions and estimating available storage. You can get a reference to this interface using either navigator.storage or WorkerNavigator.storage. Available only in secure contexts.
 */
declare class StorageManager {

  /**
   * The **`estimate()`** method of the StorageManager interface asks the Storage Manager for how much storage the current origin takes up (usage), and how much space is available (quota).
   */
  estimate(): Promise<StorageEstimate>;

  /**
   * The **`getDirectory()`** method of the StorageManager interface is used to obtain a reference to a FileSystemDirectoryHandle object allowing access to a directory and its contents, stored in the origin private file system (OPFS).
   */
  getDirectory(): Promise<FileSystemDirectoryHandle>;

  /**
   * The **`persist()`** method of the StorageManager interface requests permission to use persistent storage, and returns a Promise that resolves to true if permission is granted and bucket mode is persistent, and false otherwise. The browser may or may not honor the request, depending on browser-specific rules. (For more details, see the guide to Storage quotas and eviction criteria.)
   */
  persist(): Promise<boolean>;

  /**
   * The **`persisted()`** method of the StorageManager interface returns a Promise that resolves to true if your site's storage bucket is persistent.
   */
  persisted(): Promise<boolean>;

  /**
   * Prototype shared by instances of `StorageManager`. Use it to inspect the instance API.
   */
  static prototype: StorageManager;

  /**
   * Construct an instance with `new StorageManager()`.
   *
   * The **`StorageManager`** interface of the Storage API provides an interface for managing persistence permissions and estimating available storage. You can get a reference to this interface using either navigator.storage or WorkerNavigator.storage. Available only in secure contexts.
   */
  constructor();
}
