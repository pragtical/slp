/**
 * Pass an options object to `new ContentVisibilityAutoStateChangeEvent()`. Supported fields include `skipped`.
 */
declare class ContentVisibilityAutoStateChangeEventInit extends EventInit {

  /**
   * A boolean, which is set to `true` if the user agent skips the element's contents, or `false` otherwise.
   */
  skipped: boolean;
}
