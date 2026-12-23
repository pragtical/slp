/**
 * Options for import node. Pass to `document.importNode()`. Supported fields include `customElementRegistry` and `selfOnly`.
 */
declare class ImportNodeOptions {

  /**
   * Optional custom element registry for `ImportNodeOptions`. Pass to `document.importNode()`.
   */
  customElementRegistry: CustomElementRegistry;

  /**
   * Optional self only for `ImportNodeOptions`. Pass to `document.importNode()`.
   */
  selfOnly: boolean;
}
