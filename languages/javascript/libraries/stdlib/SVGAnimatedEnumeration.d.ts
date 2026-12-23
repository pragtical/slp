/**
 * The **`SVGAnimatedEnumeration`** interface describes attribute values which are constants from a particular enumeration and which can be animated.
 */
declare class SVGAnimatedEnumeration {

  /**
   * The **`animVal`** property of the SVGAnimatedEnumeration interface contains the current value of an SVG enumeration. If there is no animation, it is the same value as the baseVal.
   */
  animVal: number;

  /**
   * The **`baseVal`** property of the SVGAnimatedEnumeration interface contains the initial value of an SVG enumeration.
   */
  baseVal: number;

  /**
   * Prototype shared by instances of `SVGAnimatedEnumeration`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimatedEnumeration;

  /**
   * Construct an instance with `new SVGAnimatedEnumeration()`.
   *
   * The **`SVGAnimatedEnumeration`** interface describes attribute values which are constants from a particular enumeration and which can be animated.
   */
  constructor();
}
