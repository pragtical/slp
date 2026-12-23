/**
 * The **`SVGAnimatedAngle`** interface is used for attributes of basic type <angle> which can be animated.
 */
declare class SVGAnimatedAngle {

  /**
   * The **`animVal`** read-only property of the SVGAnimatedAngle interface represents the current animated value of the associated <angle> on an SVG element. If the attribute is not currently being animated, animVal will be the same as the baseVal.
   */
  animVal: SVGAngle;

  /**
   * The **`baseVal`** read-only property of the SVGAnimatedAngle interface represents the base (non-animated) value of the associated <angle> on an SVG element. This property is used to retrieve the static value of the <angle>, unaffected by any ongoing animations.
   */
  baseVal: SVGAngle;

  /**
   * Prototype shared by instances of `SVGAnimatedAngle`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedAngle;

  /**
   * Construct an instance with `new SVGAnimatedAngle()`.
   *
   * The **`SVGAnimatedAngle`** interface is used for attributes of basic type <angle> which can be animated.
   */
  constructor();
}
