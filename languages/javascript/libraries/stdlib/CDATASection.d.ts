/**
 * The **`CDATASection`** interface represents a CDATA section that can be used within XML to include extended portions of unescaped text. When inside a CDATA section, the symbols < and & don't need escaping as they normally do.
 */
declare class CDATASection extends Text {

  /**
   * Prototype shared by instances of `CDATASection`. Use it to inspect the instance API.
   */
  static prototype: CDATASection;

  /**
   * Construct an instance with `new CDATASection()`.
   *
   * The **`CDATASection`** interface represents a CDATA section that can be used within XML to include extended portions of unescaped text. When inside a CDATA section, the symbols < and & don't need escaping as they normally do.
   */
  constructor();
}
