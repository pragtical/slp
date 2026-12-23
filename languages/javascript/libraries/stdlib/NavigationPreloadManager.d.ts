/**
 * The **`NavigationPreloadManager`** interface of the Service Worker API provides methods for managing the preloading of resources in parallel with service worker bootup. Available only in secure contexts.
 */
declare class NavigationPreloadManager {

  /**
   * The **`disable()`** method of the NavigationPreloadManager interface halts the automatic preloading of service-worker-managed resources previously started using enable() It returns a promise that resolves with undefined.
   */
  disable(): Promise<void>;

  /**
   * The **`enable()`** method of the NavigationPreloadManager interface is used to enable preloading of resources managed by the service worker. It returns a promise that resolves with undefined.
   */
  enable(): Promise<void>;

  /**
   * The **`getState()`** method of the NavigationPreloadManager interface returns a Promise that resolves to an object with properties that indicate whether preload is enabled and what value will be sent in the Service-Worker-Navigation-Preload HTTP header.
   */
  getState(): Promise<NavigationPreloadState>;

  /**
   * The **`setHeaderValue()`** method of the NavigationPreloadManager interface sets the value of the Service-Worker-Navigation-Preload header that will be sent with requests resulting from a fetch() operation made during service worker navigation preloading. It returns an empty Promise that resolves with undefined.
   */
  setHeaderValue(value: string): Promise<void>;

  /**
   * Prototype shared by instances of `NavigationPreloadManager`. Use it to inspect the instance API.
   */
  static prototype: NavigationPreloadManager;

  /**
   * Construct an instance with `new NavigationPreloadManager()`.
   *
   * The **`NavigationPreloadManager`** interface of the Service Worker API provides methods for managing the preloading of resources in parallel with service worker bootup. Available only in secure contexts.
   */
  constructor();
}
