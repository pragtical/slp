import 'dart:html';

/// Class which helps construct standard node validation policies.
///
/// By default this will not accept anything, but the 'allow*' functions can be used to expand what types of elements or attributes are allowed.
class NodeValidatorBuilder implements NodeValidator {

  /// Creates a new NodeValidatorBuilder which accepts common constructs.
  ///
  /// By default this will accept HTML5 elements and attributes with the default UriPolicy and templating elements.
  NodeValidatorBuilder.common();

  /// Declared by `dart:html`. Use `NodeValidatorBuilder();` on `NodeValidatorBuilder`.
  NodeValidatorBuilder();

  /// Add an additional validator to the current list of validators.
  ///
  /// Elements and attributes will be accepted if they are accepted by any validators.
  void add(NodeValidator validator);

  /// Allow custom elements with the specified tag name and specified attributes.
  ///
  /// This will allow the elements as custom tags (such as ), but will not allow tag extensions. Use allowTagExtension to allow tag extensions.
  void allowCustomElement(String tagName, { UriPolicy? uriPolicy, Iterable<String>? attributes, Iterable<String>? uriAttributes, });

  /// Declared by `dart:html`. Use `void allowElement(String tagName, { UriPolicy? uriPolicy, Iterable<String>? attributes, Iterable<String>? uriAttributes, });` on `NodeValidatorBuilder`.
  void allowElement(String tagName, { UriPolicy? uriPolicy, Iterable<String>? attributes, Iterable<String>? uriAttributes, });

  /// Allow common safe HTML5 elements and attributes.
  ///
  /// This list is based off of the Caja whitelists at: https://code.google.com/p/google-caja/wiki/CajaWhitelists.
  void allowHtml5({ UriPolicy? uriPolicy, });

  /// Allows image elements.
  ///
  /// The UriPolicy can be used to restrict the locations the images may be loaded from. By default this will use the default UriPolicy.
  void allowImages([ UriPolicy? uriPolicy ]);

  /// Allow inline styles on elements.
  ///
  /// If `tagName` is not specified then this allows inline styles on all elements. Otherwise tagName limits the styles to the specified elements.
  void allowInlineStyles({ String? tagName, });

  /// Allows navigation elements- Form and Anchor tags, along with common attributes.
  ///
  /// The UriPolicy can be used to restrict the locations the navigation elements are allowed to direct to. By default this will use the default UriPolicy.
  void allowNavigation([ UriPolicy? uriPolicy ]);

  /// Allow SVG elements and attributes except for known bad ones.
  void allowSvg();

  /// Allow custom tag extensions with the specified type name and specified attributes.
  ///
  /// This will allow tag extensions (such as
  void allowTagExtension(String tagName, String baseName, { UriPolicy? uriPolicy, Iterable<String>? attributes, Iterable<String>? uriAttributes, });

  /// Allow templating elements (such as and template-related attributes.
  ///
  /// This still requires other validators to allow regular attributes to be bound (such as allowHtml5).
  void allowTemplating();

  /// Allow basic text elements.
  ///
  /// This allows a subset of HTML5 elements, specifically just these tags and no attributes.
  void allowTextElements();

  /// Returns true if the attribute is allowed.
  ///
  /// The attributeName parameter will always be in lowercase.
  bool allowsAttribute(Element element, String attributeName, String value);

  /// Returns true if the tagName is an accepted type.
  bool allowsElement(Element element);

}
