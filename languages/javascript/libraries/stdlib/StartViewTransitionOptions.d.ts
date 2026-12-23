/**
 * Options for start view transition. Pass to `document.startViewTransition()`. Supported fields include `types` and `update`.
 */
declare class StartViewTransitionOptions {

  /**
   * An array of strings representing the types applied to the view transition. View transition types enable selective application of CSS styles or JavaScript logic based on the type of transition occurring. Defaults to an empty array.
   */
  types: string[] | null;

  /**
   * The same `updateCallback` function described above. Defaults to `null`.
   */
  update: ViewTransitionUpdateCallback | null;
}
