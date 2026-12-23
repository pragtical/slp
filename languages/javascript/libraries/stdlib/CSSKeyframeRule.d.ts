/**
 * The **`CSSKeyframeRule`** interface describes an object representing a set of styles for a given keyframe. It corresponds to the contents of a single keyframe of a
 */
declare class CSSKeyframeRule extends CSSRule {

  /**
   * The **`keyText`** property of the CSSKeyframeRule interface represents the keyframe selector as a comma-separated list of percentage values. The from and to keywords map to 0% and 100%, respectively.
   */
  keyText: string;

  /**
   * The read-only **`style`** property of the CSSKeyframeRule interface contains a CSSStyleDeclaration object representing the descriptors available in the
   */
  style: CSSStyleDeclaration;

  /**
   * Prototype shared by instances of `CSSKeyframeRule`. Use it to inspect the instance API.
   */
  static prototype: CSSKeyframeRule;

  /**
   * Construct an instance with `new CSSKeyframeRule()`.
   *
   * The **`CSSKeyframeRule`** interface describes an object representing a set of styles for a given keyframe. It corresponds to the contents of a single keyframe of a
   */
  constructor();
}
