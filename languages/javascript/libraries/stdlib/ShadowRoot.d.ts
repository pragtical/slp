/**
 * The **`ShadowRoot`** interface of the Shadow DOM API is the root node of a DOM subtree that is rendered separately from a document's main DOM tree.
 */
declare class ShadowRoot extends DocumentFragment,DocumentOrShadowRoot {

  /**
   * The **`clonable`** read-only property of the ShadowRoot interface returns true if the shadow root is clonable, and false otherwise.
   */
  clonable: boolean;

  /**
   * The **`delegatesFocus`** read-only property of the ShadowRoot interface returns true if the shadow root delegates focus, and false otherwise.
   */
  delegatesFocus: boolean;

  /**
   * The **`host`** read-only property of the ShadowRoot returns a reference to the DOM element the ShadowRoot is attached to.
   */
  host: Element;

  /**
   * The **`innerHTML`** property of the ShadowRoot interface gets or sets the HTML markup to the DOM tree inside the ShadowRoot.
   */
  innerHTML: string;

  /**
   * The **`mode`** read-only property of the ShadowRoot specifies its mode — either open or closed. This defines whether or not the shadow root's internal features are accessible from JavaScript.
   */
  mode: ShadowRootMode;

  /**
   * Assign a callback for the `slotchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onslotchange: ((this: ShadowRoot, ev: Event) => any) | null;

  /**
   * The **`serializable`** read-only property of the ShadowRoot interface returns true if the shadow root is serializable.
   */
  serializable: boolean;

  /**
   * The read-only **`slotAssignment`** property of the ShadowRoot interface returns the slot assignment mode for the shadow DOM tree. Nodes are either automatically assigned (named) or manually assigned (manual). The value of this property defined using the slotAssignment option when calling Element.attachShadow().
   */
  slotAssignment: SlotAssignmentMode;

  /**
   * The **`getHTML()`** method of the ShadowRoot interface is used to serialize a shadow root's DOM to an HTML string.
   */
  getHTML(options?: GetHTMLOptions): string;

  /**
   * The **`setHTMLUnsafe()`** method of the ShadowRoot interface can be used to parse HTML input into a DocumentFragment, optionally filtering out unwanted elements and attributes, and then use it to replace the existing tree in the Shadow DOM.
   */
  setHTMLUnsafe(html: string): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: ShadowRoot, ev: ShadowRootEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: ShadowRoot, ev: ShadowRootEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `ShadowRoot`. Use it to inspect the instance API.
   */
  static prototype: ShadowRoot;

  /**
   * Construct an instance with `new ShadowRoot()`.
   *
   * The **`ShadowRoot`** interface of the Shadow DOM API is the root node of a DOM subtree that is rendered separately from a document's main DOM tree.
   */
  constructor();
}
