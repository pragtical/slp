/**
 * The **`CSSUnitValue`** interface of the CSS Typed Object Model API represents values that contain a single unit type. For example, "42px" would be represented by a CSSNumericValue.
 */
declare class CSSUnitValue extends CSSNumericValue {

  /**
   * The **`CSSUnitValue.unit`** read-only property of the CSSUnitValue interface returns a string indicating the type of unit.
   */
  unit: string;

  /**
   * The **`CSSUnitValue.value`** property of the CSSUnitValue interface returns a double indicating the number of units.
   */
  value: number;

  /**
   * Prototype shared by instances of `CSSUnitValue`. Use it to inspect the instance API.
   */
  static prototype: CSSUnitValue;

  /**
   * Construct an instance with `new CSSUnitValue(value, unit)`.
   *
   * The **`CSSUnitValue`** interface of the CSS Typed Object Model API represents values that contain a single unit type. For example, "42px" would be represented by a CSSNumericValue.
   */
  constructor(value: number, unit: string);
}
