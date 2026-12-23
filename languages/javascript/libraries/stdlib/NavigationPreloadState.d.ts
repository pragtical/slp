/**
 * Navigation preload state interface. Returned by `NavigationPreloadManager.getState()`.
 */
declare class NavigationPreloadState {

  /**
   * `true` if preloading is enabled, and `false` otherwise.
   */
  enabled: boolean;

  /**
   * A string containing the value that will be sent in the `Service-Worker-Navigation-Preload` HTTP header following a preloading `fetch()`.
   */
  headerValue: string;
}
