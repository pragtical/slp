/**
 * The **`SVGAngle`** interface is used to represent a value that can be an <angle> or <number> value.
 */
declare class SVGAngle {

  /**
   * The **`unitType`** property of the SVGAngle interface is one of the unit type constants and represents the units in which this angle's value is expressed.
   */
  unitType: number;

  /**
   * The **`value`** property of the SVGAngle interface represents the floating point value of the <angle> in degrees.
   */
  value: number;

  /**
   * The **`valueAsString`** property of the SVGAngle interface represents the angle's value as a string, in the units expressed by unitType.
   */
  valueAsString: string;

  /**
   * The **`valueInSpecifiedUnits`** property of the SVGAngle interface represents the value of this angle as a number, in the units expressed by the angle's unitType.
   */
  valueInSpecifiedUnits: number;

  /**
   * The **`convertToSpecifiedUnits()`** method of the SVGAngle interface allows you to convert the angle's value to the specified unit type.
   */
  convertToSpecifiedUnits(unitType: number): void;

  /**
   * The **`newValueSpecifiedUnits()`** method of the SVGAngle interface sets the value to a number with an associated unitType, thereby replacing the values for all of the attributes on the object.
   */
  newValueSpecifiedUnits(unitType: number, valueInSpecifiedUnits: number): void;

  /**
   * Some unknown type of value.
   */
  SVG_ANGLETYPE_UNKNOWN: 0;

  /**
   * A unitless `&lt;number&gt;` interpreted as a value in degrees.
   */
  SVG_ANGLETYPE_UNSPECIFIED: 1;

  /**
   * An `&lt;angle&gt;` with a `deg` unit.
   */
  SVG_ANGLETYPE_DEG: 2;

  /**
   * An `&lt;angle&gt;` with a `rad` unit.
   */
  SVG_ANGLETYPE_RAD: 3;

  /**
   * An `&lt;angle&gt;` with a `grad` unit.
   */
  SVG_ANGLETYPE_GRAD: 4;

  /**
   * Prototype shared by instances of `SVGAngle`. Use it to inspect the instance API.
   */
  static prototype: SVGAngle;

  /**
   * Construct an instance with `new SVGAngle()`.
   *
   * The **`SVGAngle`** interface is used to represent a value that can be an <angle> or <number> value.
   */
  constructor();

  /**
   * Some unknown type of value.
   */
  static SVG_ANGLETYPE_UNKNOWN: 0;

  /**
   * A unitless `&lt;number&gt;` interpreted as a value in degrees.
   */
  static SVG_ANGLETYPE_UNSPECIFIED: 1;

  /**
   * An `&lt;angle&gt;` with a `deg` unit.
   */
  static SVG_ANGLETYPE_DEG: 2;

  /**
   * An `&lt;angle&gt;` with a `rad` unit.
   */
  static SVG_ANGLETYPE_RAD: 3;

  /**
   * An `&lt;angle&gt;` with a `grad` unit.
   */
  static SVG_ANGLETYPE_GRAD: 4;
}
