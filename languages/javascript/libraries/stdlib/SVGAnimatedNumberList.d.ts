/**
 * The **`SVGAnimatedNumberList`** interface represents a list of attributes of type <number> which can be animated.
 */
declare class SVGAnimatedNumberList {

  /**
   * The **`animVal`** read-only property of the SVGAnimatedNumberList interface represents the current animated value of an animatable attribute that accepts a list of <number> values.
   */
  animVal: SVGNumberList;

  /**
   * The **`baseVal`** read-only property of the SVGAnimatedNumberList interface represents the base (non-animated) value of an animatable attribute that accepts a list of <number> values.
   */
  baseVal: SVGNumberList;

  /**
   * Prototype shared by instances of `SVGAnimatedNumberList`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedNumberList;

  /**
   * Construct an instance with `new SVGAnimatedNumberList()`.
   *
   * The **`SVGAnimatedNumberList`** interface represents a list of attributes of type <number> which can be animated.
   */
  constructor();
}
