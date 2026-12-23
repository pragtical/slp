import 'dart:html';

/// Use `CssStyleDeclaration` from `dart:html` as a class type.
class CssStyleDeclaration {

  /// Declared by `dart:html`. Use `CssStyleDeclaration.css(String css);` on `CssStyleDeclaration`.
  CssStyleDeclaration.css(String css);

  /// Declared by `dart:html`. Use `CssStyleDeclaration();` on `CssStyleDeclaration`.
  CssStyleDeclaration();

  /// Gets the value of "background"
  String background;

  /// Gets the value of "background-attachment"
  String backgroundAttachment;

  /// Gets the value of "background-color"
  String backgroundColor;

  /// Gets the value of "background-image"
  String backgroundImage;

  /// Gets the value of "background-position"
  String backgroundPosition;

  /// Gets the value of "background-repeat"
  String backgroundRepeat;

  /// Gets the value of "border"
  String border;

  /// Gets the value of "border-bottom"
  String borderBottom;

  /// Gets the value of "border-bottom-color"
  String borderBottomColor;

  /// Gets the value of "border-bottom-style"
  String borderBottomStyle;

  /// Gets the value of "border-bottom-width"
  String borderBottomWidth;

  /// Gets the value of "border-collapse"
  String borderCollapse;

  /// Gets the value of "border-color"
  String borderColor;

  /// Gets the value of "border-left"
  String borderLeft;

  /// Gets the value of "border-left-color"
  String borderLeftColor;

  /// Gets the value of "border-left-style"
  String borderLeftStyle;

  /// Gets the value of "border-left-width"
  String borderLeftWidth;

  /// Gets the value of "border-right"
  String borderRight;

  /// Gets the value of "border-right-color"
  String borderRightColor;

  /// Gets the value of "border-right-style"
  String borderRightStyle;

  /// Gets the value of "border-right-width"
  String borderRightWidth;

  /// Gets the value of "border-spacing"
  String borderSpacing;

  /// Gets the value of "border-style"
  String borderStyle;

  /// Gets the value of "border-top"
  String borderTop;

  /// Gets the value of "border-top-color"
  String borderTopColor;

  /// Gets the value of "border-top-style"
  String borderTopStyle;

  /// Gets the value of "border-top-width"
  String borderTopWidth;

  /// Gets the value of "border-width"
  String borderWidth;

  /// Gets the value of "bottom"
  String bottom;

  /// Gets the value of "caption-side"
  String captionSide;

  /// Gets the value of "clear"
  String clear;

  /// Gets the value of "clip"
  String clip;

  /// Gets the value of "color"
  String color;

  /// Gets the value of "content"
  String content;

  /// Declared by `dart:html`. Use `String? cssFloat;` on `CssStyleDeclaration`.
  String? cssFloat;

  /// Declared by `dart:html`. Use `String? cssText;` on `CssStyleDeclaration`.
  String? cssText;

  /// Gets the value of "cursor"
  String cursor;

  /// Gets the value of "direction"
  String direction;

  /// Gets the value of "display"
  String display;

  /// Gets the value of "empty-cells"
  String emptyCells;

  /// Gets the value of "font"
  String font;

  /// Gets the value of "font-family"
  String fontFamily;

  /// Gets the value of "font-size"
  String fontSize;

  /// Gets the value of "font-style"
  String fontStyle;

  /// Gets the value of "font-variant"
  String fontVariant;

  /// Gets the value of "font-weight"
  String fontWeight;

  /// Declared by `dart:html`. Use `String getPropertyPriority(String property);` on `CssStyleDeclaration`.
  String getPropertyPriority(String property);

  /// Returns the value of the property if the provided CSS property name is supported on this element and if the value is set. Otherwise returns an empty string.
  ///
  /// Please note the property name uses camelCase, not-hyphens.
  String getPropertyValue(String propertyName);

  /// Gets the value of "height"
  String height;

  /// Declared by `dart:html`. Use `String item(int index);` on `CssStyleDeclaration`.
  String item(int index);

  /// Gets the value of "left"
  String left;

  /// Declared by `dart:html`. Use `int length;` on `CssStyleDeclaration`.
  int length;

  /// Gets the value of "letter-spacing"
  String letterSpacing;

  /// Gets the value of "line-height"
  String lineHeight;

  /// Gets the value of "list-style"
  String listStyle;

  /// Gets the value of "list-style-image"
  String listStyleImage;

  /// Gets the value of "list-style-position"
  String listStylePosition;

  /// Gets the value of "list-style-type"
  String listStyleType;

  /// Gets the value of "margin"
  String margin;

  /// Gets the value of "margin-bottom"
  String marginBottom;

  /// Gets the value of "margin-left"
  String marginLeft;

  /// Gets the value of "margin-right"
  String marginRight;

  /// Gets the value of "margin-top"
  String marginTop;

  /// Gets the value of "max-height"
  String maxHeight;

  /// Gets the value of "max-width"
  String maxWidth;

  /// Gets the value of "min-height"
  String minHeight;

  /// Gets the value of "min-width"
  String minWidth;

  /// Gets the value of "outline"
  String outline;

  /// Gets the value of "outline-color"
  String outlineColor;

  /// Gets the value of "outline-style"
  String outlineStyle;

  /// Gets the value of "outline-width"
  String outlineWidth;

  /// Gets the value of "overflow"
  String overflow;

  /// Gets the value of "padding"
  String padding;

  /// Gets the value of "padding-bottom"
  String paddingBottom;

  /// Gets the value of "padding-left"
  String paddingLeft;

  /// Gets the value of "padding-right"
  String paddingRight;

  /// Gets the value of "padding-top"
  String paddingTop;

  /// Gets the value of "page-break-after"
  String pageBreakAfter;

  /// Gets the value of "page-break-before"
  String pageBreakBefore;

  /// Gets the value of "page-break-inside"
  String pageBreakInside;

  /// Declared by `dart:html`. Use `CssRule? parentRule;` on `CssStyleDeclaration`.
  CssRule? parentRule;

  /// Gets the value of "position"
  String position;

  /// Gets the value of "quotes"
  String quotes;

  /// Declared by `dart:html`. Use `String removeProperty(String property);` on `CssStyleDeclaration`.
  String removeProperty(String property);

  /// Gets the value of "right"
  String right;

  /// Declared by `dart:html`. Use `void setProperty(String propertyName, String? value, [ String? priority ]);` on `CssStyleDeclaration`.
  void setProperty(String propertyName, String? value, [ String? priority ]);

  /// Returns true if the provided CSS property name is supported on this element.
  ///
  /// Please note the property name camelCase, not-hyphens. This method returns true if the property is accessible via an unprefixed or prefixed property.
  bool supportsProperty(String propertyName);

  /// Checks to see if CSS Transitions are supported.
  bool supportsTransitions;

  /// Gets the value of "table-layout"
  String tableLayout;

  /// Gets the value of "text-align"
  String textAlign;

  /// Gets the value of "text-decoration"
  String textDecoration;

  /// Gets the value of "text-indent"
  String textIndent;

  /// Gets the value of "text-transform"
  String textTransform;

  /// Gets the value of "top"
  String top;

  /// Gets the value of "unicode-bidi"
  String unicodeBidi;

  /// Gets the value of "vertical-align"
  String verticalAlign;

  /// Gets the value of "visibility"
  String visibility;

  /// Gets the value of "white-space"
  String whiteSpace;

  /// Gets the value of "width"
  String width;

  /// Gets the value of "word-spacing"
  String wordSpacing;

  /// Gets the value of "z-index"
  String zIndex;

}
