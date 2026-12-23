/**
 * The **`SVGAnimatedInteger`** interface is used for attributes of basic type <integer> which can be animated.
 */
declare class SVGAnimatedInteger {

  /**
   * The **`animVal`** property of the SVGAnimatedInteger interface represents the animated value of an <integer>. If no animation is applied, animVal equals baseVal.
   */
  animVal: number;

  /**
   * The **`baseVal`** property of the SVGAnimatedInteger interface represents the base (non-animated) value of an animatable <integer>.
   */
  baseVal: number;

  /**
   * Prototype shared by instances of `SVGAnimatedInteger`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedInteger;

  /**
   * Construct an instance with `new SVGAnimatedInteger()`.
   *
   * The **`SVGAnimatedInteger`** interface is used for attributes of basic type <integer> which can be animated.
   */
  constructor();
}
