/**
 * An **`XSLTProcessor`** applies an XSLT stylesheet transformation to an XML document to produce a new XML document as output. It has methods to load the XSLT stylesheet, to manipulate <xsl:param> parameter values, and to apply the transformation to documents.
 */
declare class XSLTProcessor {

  /**
   * The **`clearParameters()`** method of the XSLTProcessor interface removes all parameters (<xsl:param>) and their values from the stylesheet imported in the processor. The XSLTProcessor will then use the default values specified in the XSLT stylesheet.
   */
  clearParameters(): void;

  /**
   * The **`getParameter()`** method of the XSLTProcessor interface returns the value of a parameter (<xsl:param>) from the stylesheet imported in the processor.
   */
  getParameter(namespaceURI: string | null, localName: string): any;

  /**
   * The **`importStylesheet()`** method of the XSLTProcessor interface imports an XSLT stylesheet for the processor.
   */
  importStylesheet(style: Node): void;

  /**
   * The **`removeParameter()`** method of the XSLTProcessor interface removes the parameter (<xsl:param>) and its value from the stylesheet imported in the processor.
   */
  removeParameter(namespaceURI: string | null, localName: string): void;

  /**
   * The **`reset()`** method of the XSLTProcessor interface removes all parameters (<xsl:param>) and the XSLT stylesheet from the processor. The XSLTProcessor will then be in its original state when it was created.
   */
  reset(): void;

  /**
   * The **`setParameter()`** method of the XSLTProcessor interface sets the value of a parameter (<xsl:param>) in the stylesheet imported in the processor.
   */
  setParameter(namespaceURI: string | null, localName: string, value: any): void;

  /**
   * The **`transformToDocument()`** method of the XSLTProcessor interface transforms the provided Node source to a Document using the XSLT stylesheet associated with XSLTProcessor.
   */
  transformToDocument(source: Node): Document;

  /**
   * The **`transformToFragment()`** method of the XSLTProcessor interface transforms a provided Node source to a DocumentFragment using the XSLT stylesheet associated with the XSLTProcessor.
   */
  transformToFragment(source: Node, output: Document): DocumentFragment;

  /**
   * Prototype shared by instances of `XSLTProcessor`. Use it to inspect the instance API.
   */
  static prototype: XSLTProcessor;

  /**
   * Construct an instance with `new XSLTProcessor()`.
   *
   * An **`XSLTProcessor`** applies an XSLT stylesheet transformation to an XML document to produce a new XML document as output. It has methods to load the XSLT stylesheet, to manipulate <xsl:param> parameter values, and to apply the transformation to documents.
   */
  constructor();
}
