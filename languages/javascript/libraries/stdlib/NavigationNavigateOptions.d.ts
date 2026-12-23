/**
 * Options for navigation navigate. Pass to `Navigation.navigate()` and `NavigationPrecommitController.redirect()`. Supported fields include `history` and `state`.
 */
declare class NavigationNavigateOptions extends NavigationOptions {

  /**
   * Optional history for `NavigationNavigateOptions`. Pass to `Navigation.navigate()` and `NavigationPrecommitController.redirect()`.
   */
  history: NavigationHistoryBehavior;

  /**
   * Developer-defined information to be stored in the associated `NavigationHistoryEntry` once the navigation is complete, retrievable via `getState()`. This can be any data type. You might, for example, wish to store a page visit count for analytics purposes, or store UI state details so the view can be shown exactly as the user last left it. Any data stored in `state` must be structured-cloneable.
   */
  state: any;
}
