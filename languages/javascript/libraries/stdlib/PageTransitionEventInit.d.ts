/**
 * Pass an options object to `new PageTransitionEvent()`. Supported fields include `persisted`.
 */
declare class PageTransitionEventInit extends EventInit {

  /**
   * A boolean indicating if the document is loading from a cache.
   */
  persisted: boolean;
}
