/**
 * Options for check visibility. Pass to `Element.checkVisibility()`. Supported fields include `checkOpacity`, `checkVisibilityCSS`, `contentVisibilityAuto` and `opacityProperty`.
 */
declare class CheckVisibilityOptions {

  /**
   * A historic alias for `opacityProperty`.
   */
  checkOpacity: boolean;

  /**
   * A historic alias for `visibilityProperty`.
   */
  checkVisibilityCSS: boolean;

  /**
   * `true` to check if the element `content-visibility` property has (or inherits) the value `auto`, and it is currently skipping its rendering.
   */
  contentVisibilityAuto: boolean;

  /**
   * `true` to check if the element `opacity` property has (or inherits) a value of `0`.
   */
  opacityProperty: boolean;

  /**
   * `true` to check if the element is invisible due to the value of its `visibility` property.
   */
  visibilityProperty: boolean;
}
