/**
 * Options for registration. Pass to `ServiceWorkerContainer.register()`. Supported fields include `scope`, `type` and `updateViaCache`.
 */
declare class RegistrationOptions {

  /**
   * A string representing a URL that defines a service worker's registration scope; that is, what range of URLs a service worker can control.
   */
  scope: string;

  /**
   * A string specifying the type of worker to create.
   */
  type: WorkerType;

  /**
   * A string indicating how the HTTP cache is used for service worker scripts resources during updates.
   */
  updateViaCache: ServiceWorkerUpdateViaCache;
}
