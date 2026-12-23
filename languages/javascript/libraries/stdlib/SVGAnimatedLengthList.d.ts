/**
 * The **`SVGAnimatedLengthList`** interface is used for attributes of type SVGLengthList which can be animated.
 */
declare class SVGAnimatedLengthList {

  /**
   * The **`animVal`** read-only property of the SVGAnimatedLengthList interface represents the animated value of an attribute that accepts a list of <length>, <percentage>, or <number> values.
   */
  animVal: SVGLengthList;

  /**
   * The **`baseVal`** read-only property of the SVGAnimatedLengthList interface represents the base (non-animated) value of an animatable attribute that accepts a list of <length>, <percentage>, or <number> values.
   */
  baseVal: SVGLengthList;

  /**
   * Prototype shared by instances of `SVGAnimatedLengthList`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedLengthList;

  /**
   * Construct an instance with `new SVGAnimatedLengthList()`.
   *
   * The **`SVGAnimatedLengthList`** interface is used for attributes of type SVGLengthList which can be animated.
   */
  constructor();
}
