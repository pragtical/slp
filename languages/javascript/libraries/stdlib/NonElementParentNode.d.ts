/**
 * Non element parent node interface. Members include `getElementById`.
 */
declare class NonElementParentNode {

  /**
   * Returns the first element within node's descendants whose ID is elementId.
   */
  getElementById(elementId: string): Element | null;
}
