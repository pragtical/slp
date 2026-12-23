/**
 * The **`CSSNumericValue`** interface of the CSS Typed Object Model API represents operations that all numeric values can perform.
 */
declare class CSSNumericValue extends CSSStyleValue {

  /**
   * The **`add()`** method of the CSSNumericValue interface adds a supplied number to the CSSNumericValue.
   */
  add(...values: CSSNumberish[]): CSSNumericValue;

  /**
   * The **`div()`** method of the CSSNumericValue interface divides the CSSNumericValue by the supplied value.
   */
  div(...values: CSSNumberish[]): CSSNumericValue;

  /**
   * The **`equals()`** method of the CSSNumericValue interface returns a boolean indicating whether the passed value are strictly equal. To return a value of true, all passed values must be of the same type and value and must be in the same order. This allows structural equality to be tested quickly.
   */
  equals(...value: CSSNumberish[]): boolean;

  /**
   * The **`max()`** method of the CSSNumericValue interface returns the highest value from among the values passed. The passed values must be of the same type.
   */
  max(...values: CSSNumberish[]): CSSNumericValue;

  /**
   * The **`min()`** method of the CSSNumericValue interface returns the lowest value from among those values passed. The passed values must be of the same type.
   */
  min(...values: CSSNumberish[]): CSSNumericValue;

  /**
   * The **`mul()`** method of the CSSNumericValue interface multiplies the CSSNumericValue by the supplied value.
   */
  mul(...values: CSSNumberish[]): CSSNumericValue;

  /**
   * The **`sub()`** method of the CSSNumericValue interface subtracts a supplied number from the CSSNumericValue.
   */
  sub(...values: CSSNumberish[]): CSSNumericValue;

  /**
   * The **`to()`** method of the CSSNumericValue interface converts a numeric value from one unit to another.
   */
  to(unit: string): CSSUnitValue;

  /**
   * The **`toSum()`** method of the CSSNumericValue interface converts the object's value to a CSSMathSum object to values of the specified unit.
   */
  toSum(...units: string[]): CSSMathSum;

  /**
   * The **`type()`** method of the CSSNumericValue interface returns the type of CSSNumericValue, one of angle, flex, frequency, length, resolution, percent, percentHint, or time.
   */
  type(): CSSNumericType;

  /**
   * Prototype shared by instances of `CSSNumericValue`. Use it to inspect the instance API.
   */
  static prototype: CSSNumericValue;

  /**
   * Construct an instance with `new CSSNumericValue()`.
   *
   * The **`CSSNumericValue`** interface of the CSS Typed Object Model API represents operations that all numeric values can perform.
   */
  constructor();

  /**
   * The **`parse()`** static method of the CSSNumericValue interface converts a value string into an object whose members are value and the units.
   */
  static parse(cssText: string): CSSNumericValue;
}
