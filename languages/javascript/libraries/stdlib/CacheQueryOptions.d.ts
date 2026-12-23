/**
 * Options for cache query. Pass to `Cache.delete()` and `Cache.keys()`. Supported fields include `ignoreMethod`, `ignoreSearch` and `ignoreVary`.
 */
declare class CacheQueryOptions {

  /**
   * A boolean value that, when set to
   */
  ignoreMethod: boolean;

  /**
   * A boolean value that specifies whether the matching process should ignore the query string in the URL.
   */
  ignoreSearch: boolean;

  /**
   * A boolean value that, when set to
   */
  ignoreVary: boolean;
}
