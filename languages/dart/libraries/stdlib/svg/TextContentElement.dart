import 'dart:svg';

/// Use `TextContentElement` from `dart:svg` as a class type.
class TextContentElement extends GraphicsElement {

  /// Declared by `dart:svg`. Use `static const int LENGTHADJUST_SPACING;` on `TextContentElement`.
  static const int LENGTHADJUST_SPACING;

  /// Declared by `dart:svg`. Use `static const int LENGTHADJUST_SPACINGANDGLYPHS;` on `TextContentElement`.
  static const int LENGTHADJUST_SPACINGANDGLYPHS;

  /// Declared by `dart:svg`. Use `static const int LENGTHADJUST_UNKNOWN;` on `TextContentElement`.
  static const int LENGTHADJUST_UNKNOWN;

  /// Declared by `dart:svg`. Use `int getCharNumAtPosition(Point point);` on `TextContentElement`.
  int getCharNumAtPosition(Point point);

  /// Declared by `dart:svg`. Use `double getComputedTextLength();` on `TextContentElement`.
  double getComputedTextLength();

  /// Declared by `dart:svg`. Use `Point getEndPositionOfChar(int charnum);` on `TextContentElement`.
  Point getEndPositionOfChar(int charnum);

  /// Declared by `dart:svg`. Use `Rect getExtentOfChar(int charnum);` on `TextContentElement`.
  Rect getExtentOfChar(int charnum);

  /// Declared by `dart:svg`. Use `int getNumberOfChars();` on `TextContentElement`.
  int getNumberOfChars();

  /// Declared by `dart:svg`. Use `double getRotationOfChar(int charnum);` on `TextContentElement`.
  double getRotationOfChar(int charnum);

  /// Declared by `dart:svg`. Use `Point getStartPositionOfChar(int charnum);` on `TextContentElement`.
  Point getStartPositionOfChar(int charnum);

  /// Declared by `dart:svg`. Use `double getSubStringLength(int charnum, int nchars);` on `TextContentElement`.
  double getSubStringLength(int charnum, int nchars);

  /// Declared by `dart:svg`. Use `AnimatedEnumeration? lengthAdjust;` on `TextContentElement`.
  AnimatedEnumeration? lengthAdjust;

  /// Declared by `dart:svg`. Use `void selectSubString(int charnum, int nchars);` on `TextContentElement`.
  void selectSubString(int charnum, int nchars);

  /// Declared by `dart:svg`. Use `AnimatedLength? textLength;` on `TextContentElement`.
  AnimatedLength? textLength;

}
