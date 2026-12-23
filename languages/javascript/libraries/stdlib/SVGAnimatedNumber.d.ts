/**
 * The **`SVGAnimatedNumber`** interface represents attributes of type <number> which can be animated.
 */
declare class SVGAnimatedNumber {

  /**
   * The **`animVal`** read-only property of the SVGAnimatedNumber interface represents the animated value of an SVG element's numeric attribute.
   */
  animVal: number;

  /**
   * The **`baseVal`** property of the SVGAnimatedNumber interface represents the base (non-animated) value of an animatable numeric attribute.
   */
  baseVal: number;

  /**
   * Prototype shared by instances of `SVGAnimatedNumber`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedNumber;

  /**
   * Construct an instance with `new SVGAnimatedNumber()`.
   *
   * The **`SVGAnimatedNumber`** interface represents attributes of type <number> which can be animated.
   */
  constructor();
}
