/**
 * Pass an options object to `new PageRevealEvent()`. Supported fields include `viewTransition`.
 */
declare class PageRevealEventInit extends EventInit {

  /**
   * A `ViewTransition` object representing the active view transition for the related navigation. Defaults to `null` if there is no active view transition.
   */
  viewTransition: ViewTransition | null;
}
