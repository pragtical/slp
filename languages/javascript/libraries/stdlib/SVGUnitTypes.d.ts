/**
 * The **`SVGUnitTypes`** interface defines a commonly used set of constants used for reflecting gradientUnits, patternContentUnits and other similar attributes.
 */
declare class SVGUnitTypes {

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  SVG_UNIT_TYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `userSpaceOnUse`.
   */
  SVG_UNIT_TYPE_USERSPACEONUSE: 1;

  /**
   * Corresponds to the value `objectBoundingBox`.
   */
  SVG_UNIT_TYPE_OBJECTBOUNDINGBOX: 2;

  /**
   * Prototype shared by instances of `SVGUnitTypes`. Use it to inspect the instance API.
   */
  static prototype: SVGUnitTypes;

  /**
   * Construct an instance with `new SVGUnitTypes()`.
   *
   * The **`SVGUnitTypes`** interface defines a commonly used set of constants used for reflecting gradientUnits, patternContentUnits and other similar attributes.
   */
  constructor();

  /**
   * The type is not one of predefined types. It is invalid to attempt to define a new value of this type or to attempt to switch an existing value to this type.
   */
  static SVG_UNIT_TYPE_UNKNOWN: 0;

  /**
   * Corresponds to the value `userSpaceOnUse`.
   */
  static SVG_UNIT_TYPE_USERSPACEONUSE: 1;

  /**
   * Corresponds to the value `objectBoundingBox`.
   */
  static SVG_UNIT_TYPE_OBJECTBOUNDINGBOX: 2;
}
