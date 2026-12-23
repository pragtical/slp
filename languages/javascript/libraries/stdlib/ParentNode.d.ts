/**
 * A DOM node that can contain children. Document, document fragments and
 * elements share the same selector and insertion methods.
 */
declare class ParentNode extends Node {

  /**
   * The `Document.childElementCount` read-only property returns the number of child elements of the document.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/childElementCount)
   */
  childElementCount: number;

  /**
   * Returns the child elements.
   */
  children: HTMLCollection;

  /**
   * Returns the first child that is an element, and null otherwise.
   */
  firstElementChild: Element | null;

  /**
   * Returns the last child that is an element, and null otherwise.
   */
  lastElementChild: Element | null;

  /**
   * Inserts nodes after the last child of node, while replacing strings in nodes with equivalent Text nodes.
   */
  append(...nodes: (Node | string)[]): void;

  /**
   * The `moveBefore()` method of the `Document` interface moves a given `Node` inside the `Document` DOM node as a direct child, before a given reference node.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/moveBefore)
   */
  moveBefore(node: Node, child: Node | null): void;

  /**
   * Inserts nodes before the first child of node, while replacing strings in nodes with equivalent Text nodes.
   */
  prepend(...nodes: (Node | string)[]): void;

  /**
   * Returns the first element that is a descendant of node that matches selectors.
   */
  querySelector(selectors: K): HTMLElementTagNameMap[K] | null;

  /**
   * Returns the first element that is a descendant of node that matches selectors.
   */
  querySelector(selectors: K): SVGElementTagNameMap[K] | null;

  /**
   * Returns the first element that is a descendant of node that matches selectors.
   */
  querySelector(selectors: K): MathMLElementTagNameMap[K] | null;

  /**
   * Returns the first element that is a descendant of node that matches selectors.
   */
  querySelector(selectors: K): HTMLElementDeprecatedTagNameMap[K] | null;

  /**
   * Find the first descendant matching a CSS selector. Check for `null`
   * before using the result. For example, `document.querySelector("main")`.
   */
  querySelector(selectors: string): E | null;

  /**
   * Returns all element descendants of node that match selectors.
   */
  querySelectorAll(selectors: K): NodeListOf<HTMLElementTagNameMap[K]>;

  /**
   * Returns all element descendants of node that match selectors.
   */
  querySelectorAll(selectors: K): NodeListOf<SVGElementTagNameMap[K]>;

  /**
   * Returns all element descendants of node that match selectors.
   */
  querySelectorAll(selectors: K): NodeListOf<MathMLElementTagNameMap[K]>;

  /**
   * Returns all element descendants of node that match selectors.
   */
  querySelectorAll(selectors: K): NodeListOf<HTMLElementDeprecatedTagNameMap[K]>;

  /**
   * Collect matching descendants in document order. This is a snapshot,
   * so repeat the query after modifying the DOM to refresh the results.
   */
  querySelectorAll(selectors: string): NodeListOf<E>;

  /**
   * Replace all children of node with nodes, while replacing strings in nodes with equivalent Text nodes.
   */
  replaceChildren(...nodes: (Node | string)[]): void;
}
