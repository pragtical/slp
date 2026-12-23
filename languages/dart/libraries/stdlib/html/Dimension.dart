import 'dart:html';

/// Class representing a length measurement in CSS.
class Dimension {

  /// Set this CSS Dimension to a centimeter `value`.
  Dimension.cm(num _value);

  /// Construct a Dimension object from the valid, simple CSS string `cssValue` that represents a distance measurement.
  ///
  /// This constructor is intended as a convenience method for working with simplistic CSS length measurements. Non-numeric values such as `auto` or `inherit` or invalid CSS will cause this constructor to throw a FormatError.
  Dimension.css(String cssValue);

  /// Set this CSS Dimension to the specified number of ems.
  ///
  /// 1em is equal to the current font size. (So 2ems is equal to double the font size). This is useful for producing website layouts that scale nicely with the user's desired font size.
  Dimension.em(num _value);

  /// Set this CSS Dimension to the specified number of x-heights.
  ///
  /// One ex is equal to the x-height of a font's baseline to its mean line, generally the height of the letter "x" in the font, which is usually about half the font-size.
  Dimension.ex(num _value);

  /// Set this CSS Dimension to an inch `value`.
  Dimension.inch(num _value);

  /// Set this CSS Dimension to a millimeter `value`.
  Dimension.mm(num _value);

  /// Set this CSS Dimension to a pica `value`.
  Dimension.pc(num _value);

  /// Set this CSS Dimension to a percentage `value`.
  Dimension.percent(num _value);

  /// Set this CSS Dimension to a point `value`.
  Dimension.pt(num _value);

  /// Set this CSS Dimension to a pixel `value`.
  Dimension.px(num _value);

  /// Print out the CSS String representation of this value.
  String toString();

  /// Return a unitless, numerical value of this CSS value.
  num value;

}
