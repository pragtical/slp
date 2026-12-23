/**
 * The **`CSSPositionTryRule`** interface describes an object representing a
 */
declare class CSSPositionTryRule extends CSSRule {

  /**
   * The **`name`** read-only property of the CSSPositionTryRule interface represents the name of the position try fallback option specified by the
   */
  name: string;

  /**
   * The read-only **`style`** property of the CSSPositionTryRule interface contains a CSSPositionTryDescriptors object representing the descriptors available in the
   */
  style: CSSPositionTryDescriptors;

  /**
   * Prototype shared by instances of `CSSPositionTryRule`. Use it to inspect the instance API.
   */
  static prototype: CSSPositionTryRule;

  /**
   * Construct an instance with `new CSSPositionTryRule()`.
   *
   * The **`CSSPositionTryRule`** interface describes an object representing a
   */
  constructor();
}
