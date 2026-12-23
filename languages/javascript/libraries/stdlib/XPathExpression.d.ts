/**
 * This interface is a compiled XPath expression that can be evaluated on a document or specific node to return information from its DOM tree.
 */
declare class XPathExpression {

  /**
   * The **`evaluate()`** method of the XPathExpression interface executes an XPath expression on the given node or document and returns an XPathResult.
   */
  evaluate(contextNode: Node, type?: number, result?: XPathResult | null): XPathResult;

  /**
   * Prototype shared by instances of `XPathExpression`. Use it to inspect the instance API.
   */
  static prototype: XPathExpression;

  /**
   * Construct an instance with `new XPathExpression()`.
   *
   * This interface is a compiled XPath expression that can be evaluated on a document or specific node to return information from its DOM tree.
   */
  constructor();
}
