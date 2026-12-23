/**
 * Pass an options object to `new PageSwapEvent()`. Supported fields include `activation` and `viewTransition`.
 */
declare class PageSwapEventInit extends EventInit {

  /**
   * A `NavigationActivation` object representing the navigation type and current and destination document history entries. Defaults to `null` if the associated navigation is a cross-origin navigation.
   */
  activation: NavigationActivation | null;

  /**
   * A `ViewTransition` object representing the active view transition for the related navigation. Defaults to `null` if there is no active view transition.
   */
  viewTransition: ViewTransition | null;
}
