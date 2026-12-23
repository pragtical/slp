/**
 * The **`SVGAnimatedRect`** interface represents an SVGRect attribute that can be animated.
 */
declare class SVGAnimatedRect {

  /**
   * The **`animVal`** read-only property of the SVGAnimatedRect interface represents the current animated value of the viewBox attribute of an SVG element as a read-only DOMRectReadOnly object. It provides access to the rectangle's dynamic state, including the x, y, width, and height values during the animation.
   */
  animVal: DOMRectReadOnly;

  /**
   * The **`baseVal`** read-only property of the SVGAnimatedRect interface represents the current non-animated value of the viewBox attribute of an SVG element.
   */
  baseVal: DOMRect;

  /**
   * Prototype shared by instances of `SVGAnimatedRect`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedRect;

  /**
   * Construct an instance with `new SVGAnimatedRect()`.
   *
   * The **`SVGAnimatedRect`** interface represents an SVGRect attribute that can be animated.
   */
  constructor();
}
