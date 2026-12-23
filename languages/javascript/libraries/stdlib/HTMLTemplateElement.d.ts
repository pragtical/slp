/**
 * The **`HTMLTemplateElement`** interface enables access to the contents of an HTML <template> element.
 */
declare class HTMLTemplateElement extends HTMLElement {

  /**
   * The **`content`** property of the HTMLTemplateElement interface returns the <template> element's template contents as a DocumentFragment. This content's ownerDocument is a separate Document from the one that contains the <template> element itself — unless the containing document is itself constructed for the purpose of holding template content.
   */
  content: DocumentFragment;

  /**
   * The **`shadowRootClonable`** property reflects the value of the shadowrootclonable attribute of the associated <template> element.
   */
  shadowRootClonable: boolean;

  /**
   * The `shadowRootCustomElementRegistry` property of the `HTMLTemplateElement` interface reflects the value of the `shadowrootcustomelementregistry` attribute of the associated element.
   */
  shadowRootCustomElementRegistry: string;

  /**
   * The **`shadowRootDelegatesFocus`** property of the HTMLTemplateElement interface reflects the value of the shadowrootdelegatesfocus attribute of the associated <template> element.
   */
  shadowRootDelegatesFocus: boolean;

  /**
   * The **`shadowRootMode`** property of the HTMLTemplateElement interface reflects the value of the shadowrootmode attribute of the associated <template> element.
   */
  shadowRootMode: string;

  /**
   * The **`shadowRootSerializable`** property reflects the value of the shadowrootserializable attribute of the associated <template> element.
   */
  shadowRootSerializable: boolean;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: HTMLTemplateElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: HTMLTemplateElement, ev: HTMLElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `HTMLTemplateElement`. Use it to inspect the instance API.
   */
  static prototype: HTMLTemplateElement;

  /**
   * Construct an instance with `new HTMLTemplateElement()`.
   *
   * The **`HTMLTemplateElement`** interface enables access to the contents of an HTML <template> element.
   */
  constructor();
}
