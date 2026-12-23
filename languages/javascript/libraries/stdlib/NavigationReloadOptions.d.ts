/**
 * Options for navigation reload. Pass to `Navigation.reload()`. Supported fields include `state`.
 */
declare class NavigationReloadOptions extends NavigationOptions {

  /**
   * Developer-defined information to be stored in the associated `NavigationHistoryEntry` once the navigation is complete, retrievable via `getState()`.
   */
  state: any;
}
