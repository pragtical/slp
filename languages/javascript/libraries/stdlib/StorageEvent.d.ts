/**
 * The **`StorageEvent`** interface is implemented by the storage event, which is sent to a window when a storage area the window has access to is changed within the context of another document.
 */
declare class StorageEvent extends Event {

  /**
   * The **`key`** property of the StorageEvent interface returns the key for the storage item that was changed.
   */
  key: string | null;

  /**
   * The **`newValue`** property of the StorageEvent interface returns the new value of the storage item whose value was changed.
   */
  newValue: string | null;

  /**
   * The **`oldValue`** property of the StorageEvent interface returns the original value of the storage item whose value changed.
   */
  oldValue: string | null;

  /**
   * The **`storageArea`** property of the StorageEvent interface returns the storage object that was affected.
   */
  storageArea: Storage | null;

  /**
   * The **`url`** property of the StorageEvent interface returns the URL of the document whose storage changed.
   */
  url: string;

  /**
   * The **`StorageEvent.initStorageEvent()`** method is used to initialize the value of a StorageEvent.
   */
  initStorageEvent(type: string, bubbles?: boolean, cancelable?: boolean, key?: string | null, oldValue?: string | null, newValue?: string | null, url?: string | URL, storageArea?: Storage | null): void;

  /**
   * Prototype shared by instances of `StorageEvent`. Use it to inspect the instance API.
   */
  static prototype: StorageEvent;

  /**
   * Construct an instance with `new StorageEvent(type, eventInitDict)`.
   *
   * The **`StorageEvent`** interface is implemented by the storage event, which is sent to a window when a storage area the window has access to is changed within the context of another document.
   */
  constructor(type: string, eventInitDict?: StorageEventInit);
}
