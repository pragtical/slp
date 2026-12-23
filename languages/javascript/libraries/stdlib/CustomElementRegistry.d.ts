/**
 * The **`CustomElementRegistry`** interface provides methods for registering custom elements and querying registered elements. To get an instance of it, use the window.customElements property.
 */
declare class CustomElementRegistry {

  /**
   * The **`define()`** method of the CustomElementRegistry interface adds a definition for a custom element to the custom element registry, mapping its name to the constructor which will be used to create it.
   */
  define(name: string, constructor: CustomElementConstructor, options?: ElementDefinitionOptions): void;

  /**
   * The **`get()`** method of the CustomElementRegistry interface returns the constructor for a previously-defined custom element.
   */
  get(name: string): CustomElementConstructor | undefined;

  /**
   * The **`getName()`** method of the CustomElementRegistry interface returns the name for a previously-defined custom element.
   */
  getName(constructor: CustomElementConstructor): string | null;

  /**
   * The `initialize()` method of the `CustomElementRegistry` interface associates this registry with a DOM subtree, setting the `customElementRegistry` of each inclusive descendant that doesn't already have one, and attempting to upgrade any custom elements found.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/CustomElementRegistry/initialize)
   */
  initialize(root: Node): void;

  /**
   * The **`upgrade()`** method of the CustomElementRegistry interface upgrades all shadow-containing custom elements in a Node subtree, even before they are connected to the main document.
   */
  upgrade(root: Node): void;

  /**
   * The **`whenDefined()`** method of the CustomElementRegistry interface returns a Promise that resolves when the named element is defined.
   */
  whenDefined(name: string): Promise<CustomElementConstructor>;

  /**
   * Prototype shared by instances of `CustomElementRegistry`. Use it to inspect the instance API.
   */
  static prototype: CustomElementRegistry;

  /**
   * Construct an instance with `new CustomElementRegistry()`.
   *
   * The **`CustomElementRegistry`** interface provides methods for registering custom elements and querying registered elements. To get an instance of it, use the window.customElements property.
   */
  constructor();
}
