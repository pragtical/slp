/**
 * The **`SVGLength`** interface correspond to the <length> basic data type.
 */
declare class SVGLength {

  /**
   * The **`unitType`** property of the SVGLength interface that represents type of the value as specified by one of the SVG_LENGTHTYPE_* constants defined on this interface.
   */
  unitType: number;

  /**
   * The **`value`** property of the SVGLength interface represents the floating point value of the <length> in user units.
   */
  value: number;

  /**
   * The **`valueAsString`** property of the SVGLength interface represents the <length>'s value as a string, in the units expressed by unitType.
   */
  valueAsString: string;

  /**
   * The **`valueInSpecifiedUnits`** property of the SVGLength interface represents floating point value, in the units expressed by unitType.
   */
  valueInSpecifiedUnits: number;

  /**
   * The **`convertToSpecifiedUnits()`** method of the SVGLength interface allows you to convert the length's value to the specified unit type.
   */
  convertToSpecifiedUnits(unitType: number): void;

  /**
   * The **`newValueSpecifiedUnits()`** method of the SVGLength interface resets the value as a number with an associated unitType, thereby replacing the values for all of the attributes on the object.
   */
  newValueSpecifiedUnits(unitType: number, valueInSpecifiedUnits: number): void;

  /**
   * The unit type is not one of predefined unit types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_LENGTHTYPE_UNKNOWN: 0;

  /**
   * No unit type was provided (i.e., a unitless value was specified), which indicates a value in user units.
   */
  SVG_LENGTHTYPE_NUMBER: 1;

  /**
   * A percentage value was specified.
   */
  SVG_LENGTHTYPE_PERCENTAGE: 2;

  /**
   * A value was specified using the `em` units.
   */
  SVG_LENGTHTYPE_EMS: 3;

  /**
   * A value was specified using the `ex` units.
   */
  SVG_LENGTHTYPE_EXS: 4;

  /**
   * A value was specified using the `px` units.
   */
  SVG_LENGTHTYPE_PX: 5;

  /**
   * A value was specified using the `cm` units.
   */
  SVG_LENGTHTYPE_CM: 6;

  /**
   * A value was specified using the `mm` units.
   */
  SVG_LENGTHTYPE_MM: 7;

  /**
   * A value was specified using the `in` units.
   */
  SVG_LENGTHTYPE_IN: 8;

  /**
   * A value was specified using the `pt` units.
   */
  SVG_LENGTHTYPE_PT: 9;

  /**
   * A value was specified using the `pc` units.
   */
  SVG_LENGTHTYPE_PC: 10;

  /**
   * Prototype shared by instances of `SVGLength`. Use it to inspect the instance API.
   */
  static prototype: SVGLength;

  /**
   * Construct an instance with `new SVGLength()`.
   *
   * The **`SVGLength`** interface correspond to the <length> basic data type.
   */
  constructor();

  /**
   * The unit type is not one of predefined unit types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_LENGTHTYPE_UNKNOWN: 0;

  /**
   * No unit type was provided (i.e., a unitless value was specified), which indicates a value in user units.
   */
  static SVG_LENGTHTYPE_NUMBER: 1;

  /**
   * A percentage value was specified.
   */
  static SVG_LENGTHTYPE_PERCENTAGE: 2;

  /**
   * A value was specified using the `em` units.
   */
  static SVG_LENGTHTYPE_EMS: 3;

  /**
   * A value was specified using the `ex` units.
   */
  static SVG_LENGTHTYPE_EXS: 4;

  /**
   * A value was specified using the `px` units.
   */
  static SVG_LENGTHTYPE_PX: 5;

  /**
   * A value was specified using the `cm` units.
   */
  static SVG_LENGTHTYPE_CM: 6;

  /**
   * A value was specified using the `mm` units.
   */
  static SVG_LENGTHTYPE_MM: 7;

  /**
   * A value was specified using the `in` units.
   */
  static SVG_LENGTHTYPE_IN: 8;

  /**
   * A value was specified using the `pt` units.
   */
  static SVG_LENGTHTYPE_PT: 9;

  /**
   * A value was specified using the `pc` units.
   */
  static SVG_LENGTHTYPE_PC: 10;
}
