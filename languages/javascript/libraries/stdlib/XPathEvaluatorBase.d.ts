/**
 * X path evaluator base interface. Members include `createExpression`, `createNSResolver` and `evaluate`.
 */
declare class XPathEvaluatorBase {

  /**
   * This method compiles an `XPathExpression` which can then be used for (repeated) evaluations.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/createExpression)
   */
  createExpression(expression: string, resolver?: XPathNSResolver | null): XPathExpression;

  /**
   * The `createNSResolver()` method of the `XPathEvaluator` interface used to create a custom `XPathNSResolver` object. It now returns the input as-is and is only kept for compatibility reasons.
   */
  createNSResolver(nodeResolver: Node): Node;

  /**
   * The `evaluate()` method of the `Document` interface selects elements based on the XPath expression given in parameters.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/evaluate)
   */
  evaluate(expression: string, contextNode: Node, resolver?: XPathNSResolver | null, type?: number, result?: XPathResult | null): XPathResult;
}
