import 'dart:html';

/// Use `XPathEvaluator` from `dart:html` as a class type.
class XPathEvaluator {

  /// Declared by `dart:html`. Use `XPathEvaluator();` on `XPathEvaluator`.
  XPathEvaluator();

  /// Declared by `dart:html`. Use `XPathExpression createExpression(String expression, XPathNSResolver? resolver);` on `XPathEvaluator`.
  XPathExpression createExpression(String expression, XPathNSResolver? resolver);

  /// Declared by `dart:html`. Use `XPathNSResolver createNSResolver(Node nodeResolver);` on `XPathEvaluator`.
  XPathNSResolver createNSResolver(Node nodeResolver);

  /// Declared by `dart:html`. Use `XPathResult evaluate(String expression, Node contextNode, XPathNSResolver? resolver, [ int? type, Object? inResult, ]);` on `XPathEvaluator`.
  XPathResult evaluate(String expression, Node contextNode, XPathNSResolver? resolver, [ int? type, Object? inResult, ]);

}
