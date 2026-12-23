/**
 * The **`SVGAnimatedTransformList`** interface represents attributes which take a list of numbers and which can be animated.
 */
declare class SVGAnimatedTransformList {

  /**
   * The **`animVal`** read-only property of the SVGAnimatedTransformList interface represents the animated value of the transform attribute of an SVG element.
   */
  animVal: SVGTransformList;

  /**
   * The **`baseVal`** read-only property of the SVGAnimatedTransformList interface represents the non-animated value of the transform attribute of an SVG element.
   */
  baseVal: SVGTransformList;

  /**
   * Prototype shared by instances of `SVGAnimatedTransformList`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedTransformList;

  /**
   * Construct an instance with `new SVGAnimatedTransformList()`.
   *
   * The **`SVGAnimatedTransformList`** interface represents attributes which take a list of numbers and which can be animated.
   */
  constructor();
}
