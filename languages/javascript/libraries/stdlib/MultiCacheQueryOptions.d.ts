/**
 * Options for multi cache query. Pass to `CacheStorage.match()`. Supported fields include `cacheName`.
 */
declare class MultiCacheQueryOptions extends CacheQueryOptions {

  /**
   * A string that represents a specific
   */
  cacheName: string;
}
