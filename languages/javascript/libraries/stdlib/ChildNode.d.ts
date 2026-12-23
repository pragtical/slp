/**
 * Extends `Node` with child node behavior. Members include `after`, `before`, `remove` and `replaceWith`.
 */
declare class ChildNode extends Node {

  /**
   * Inserts nodes just after node, while replacing strings in nodes with equivalent Text nodes.
   */
  after(...nodes: (Node | string)[]): void;

  /**
   * Inserts nodes just before node, while replacing strings in nodes with equivalent Text nodes.
   */
  before(...nodes: (Node | string)[]): void;

  /**
   * Removes node.
   */
  remove(): void;

  /**
   * Replaces node with nodes, while replacing strings in nodes with equivalent Text nodes.
   */
  replaceWith(...nodes: (Node | string)[]): void;
}
