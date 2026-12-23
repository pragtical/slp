import 'dart:html';

/// Interface used to validate that only accepted elements and attributes are allowed while parsing HTML strings into DOM nodes.
///
/// In general, customization of validation behavior should be done via the NodeValidatorBuilder class to mitigate the chances of incorrectly implementing validation rules.
class NodeValidator {

  /// Construct a default NodeValidator which only accepts whitelisted HTML5 elements and attributes.
  ///
  /// If a uriPolicy is not specified then the default uriPolicy will be used.
  NodeValidator({ UriPolicy? uriPolicy, });

  /// Declared by `dart:html`. Use `NodeValidator.throws(NodeValidator base);` on `NodeValidator`.
  NodeValidator.throws(NodeValidator base);

  /// Returns true if the attribute is allowed.
  ///
  /// The attributeName parameter will always be in lowercase.
  bool allowsAttribute(Element element, String attributeName, String value);

  /// Returns true if the tagName is an accepted type.
  bool allowsElement(Element element);

}
