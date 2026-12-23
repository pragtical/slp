/**
 * Extends `HTMLCollectionBase` with HTML collection of behavior. Returned by `Element.getElementsByClassName()` and `Element.getElementsByTagName()`.
 */
declare class HTMLCollectionOf extends HTMLCollectionBase {

  /**
   * Item on `HTMLCollectionOf`. Returns `T | null`.
   */
  item(index: number): T | null;

  /**
   * Named item on `HTMLCollectionOf`. Returns `T | null`.
   */
  namedItem(name: string): T | null;
}
