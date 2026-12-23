/**
 * Pass an options object to `new StorageEvent()`. Supported fields include `key`, `newValue`, `oldValue` and `storageArea`.
 */
declare class StorageEventInit extends EventInit {

  /**
   * A string that represents the key for the storage item that changed. Defaults to `null`.
   */
  key: string | null;

  /**
   * A string with the new value of the `key`. Defaults to `null`.
   */
  newValue: string | null;

  /**
   * A string containing the original value of the storage item. Defaults to `null`.
   */
  oldValue: string | null;

  /**
   * A `Storage` object that represents the storage that was affected. Defaults to `null`.
   */
  storageArea: Storage | null;

  /**
   * A string with the URL of the document whose storage changed.
   */
  url: string;
}
