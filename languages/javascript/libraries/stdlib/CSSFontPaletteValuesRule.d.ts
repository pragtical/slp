/**
 * The **`CSSFontPaletteValuesRule`** interface represents an
 */
declare class CSSFontPaletteValuesRule extends CSSRule {

  /**
   * The read-only **`basePalette`** property of the CSSFontPaletteValuesRule interface indicates the base palette associated with the rule.
   */
  basePalette: string;

  /**
   * The read-only **`fontFamily`** property of the CSSFontPaletteValuesRule interface lists the font families the rule can be applied to. The font families must be named families; generic families like courier are not valid.
   */
  fontFamily: string;

  /**
   * The read-only **`name`** property of the CSSFontPaletteValuesRule interface represents the name identifying the associated
   */
  name: string;

  /**
   * The read-only **`overrideColors`** property of the CSSFontPaletteValuesRule interface is a string containing a list of color index and color pair that are to be used instead. It is specified in the same format as the corresponding override-colors descriptor.
   */
  overrideColors: string;

  /**
   * Prototype shared by instances of `CSSFontPaletteValuesRule`. Use it to inspect the instance API.
   */
  static prototype: CSSFontPaletteValuesRule;

  /**
   * Construct an instance with `new CSSFontPaletteValuesRule()`.
   *
   * The **`CSSFontPaletteValuesRule`** interface represents an
   */
  constructor();
}
