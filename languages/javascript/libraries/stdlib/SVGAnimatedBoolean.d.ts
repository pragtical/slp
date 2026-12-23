/**
 * The **`SVGAnimatedBoolean`** interface is used for attributes of type boolean which can be animated.
 */
declare class SVGAnimatedBoolean {

  /**
   * The **`animVal`** read-only property of the SVGAnimatedBoolean interface represents the current animated value of the associated animatable boolean SVG attribute. If the attribute is not animated, animVal is the same as SVGAnimatedBoolean.baseVal.
   */
  animVal: boolean;

  /**
   * The **`baseVal`** property of the SVGAnimatedBoolean interface is the value of the associated animatable boolean SVG attribute in its base (none-animated) state. It reflects the value of the associated animatable boolean attribute when no animations are applied.
   */
  baseVal: boolean;

  /**
   * Prototype shared by instances of `SVGAnimatedBoolean`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedBoolean;

  /**
   * Construct an instance with `new SVGAnimatedBoolean()`.
   *
   * The **`SVGAnimatedBoolean`** interface is used for attributes of type boolean which can be animated.
   */
  constructor();
}
