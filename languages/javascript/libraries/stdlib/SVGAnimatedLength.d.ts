/**
 * The **`SVGAnimatedLength`** interface represents attributes of type <length> which can be animated.
 */
declare class SVGAnimatedLength {

  /**
   * The **`animVal`** property of the SVGAnimatedLength interface contains the current value of an SVG enumeration. If there is no animation, it is the same value as the baseVal.
   */
  animVal: SVGLength;

  /**
   * The **`baseVal`** property of the SVGAnimatedLength interface contains the initial value of an SVG enumeration.
   */
  baseVal: SVGLength;

  /**
   * Prototype shared by instances of `SVGAnimatedLength`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedLength;

  /**
   * Construct an instance with `new SVGAnimatedLength()`.
   *
   * The **`SVGAnimatedLength`** interface represents attributes of type <length> which can be animated.
   */
  constructor();
}
