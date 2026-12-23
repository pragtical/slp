import 'dart:convert';

/// HTML escape modes.
///
/// Allows specifying a mode for HTML escaping that depends on the context where the escaped result is going to be used. The relevant contexts are:
class HtmlEscapeMode {

  /// Create a custom escaping mode.
  ///
  /// The `name` is only used as the result of toString, and defaults to `'custom'` if not provided.
  HtmlEscapeMode({ String name = "custom", bool escapeLtGt = false, bool escapeQuot = false, bool escapeApos = false, bool escapeSlash = false, });

  /// Escaping mode for text going into double-quoted HTML attribute values.
  ///
  /// The result should not be used as the content of an unquoted or single-quoted attribute value.
  static const HtmlEscapeMode attribute;

  /// Escaping mode for text going into HTML element content.
  ///
  /// The escaping only works for elements with normal HTML content, and not, for example, for script or style element content, which require escapes matching their particular content syntax.
  static const HtmlEscapeMode element;

  /// Whether to escape "'" (apostrophe).
  bool escapeApos;

  /// Whether to escape '<' and '>'.
  bool escapeLtGt;

  /// Whether to escape '"' (quote).
  bool escapeQuot;

  /// Whether to escape "/" (forward slash, solidus).
  ///
  /// Escaping a slash is recommended to avoid cross-site scripting attacks by the Open Web Application Security Project
  bool escapeSlash;

  /// Escaping mode for text going into single-quoted HTML attribute values.
  ///
  /// The result should not be used as the content of an unquoted or double-quoted attribute value.
  static const HtmlEscapeMode sqAttribute;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Default escaping mode, which escapes all characters.
  ///
  /// The result of such an escaping is usable both in element content and in any attribute value.
  static const HtmlEscapeMode unknown;

}
