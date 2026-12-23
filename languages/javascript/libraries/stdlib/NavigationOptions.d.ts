/**
 * Options for navigation. Pass to `Navigation.back()` and `Navigation.forward()`. Supported fields include `info`.
 */
declare class NavigationOptions {

  /**
   * Developer-defined information to be passed along to the `navigate` event, made available in `NavigateEvent.info`. This can be any data type. You might, for example, wish to display newly-navigated content with a different animation depending on how it was navigated to (swipe left, swipe right, or go home). A string indicating which animation to use could be passed in as `info`.
   */
  info: any;
}
