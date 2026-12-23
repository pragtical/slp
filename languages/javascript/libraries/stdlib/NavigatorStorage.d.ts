/**
 * Available only in secure contexts.
 */
declare class NavigatorStorage {

  /**
   * The `Navigator.storage` read-only property returns the singleton `StorageManager` object used to access the overall storage capabilities of the browser for the current site or app. The returned object lets you examine and configure persistence of data stores and learn approximately how much more space your browser has available for local storage use.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Navigator/storage)
   */
  storage: StorageManager;
}
