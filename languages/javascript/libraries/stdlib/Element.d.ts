/**
 * **`Element`** is the most general base class from which all element objects (i.e., objects that represent elements) in a Document inherit. It only has methods and properties common to all kinds of elements. More specific classes inherit from Element.
 */
declare class Element extends Node,ARIAMixin,Animatable,ChildNode,NonDocumentTypeChildNode,ParentNode,Slottable {

  /**
   * The **`Element.attributes`** property returns a live collection of all attribute nodes registered to the specified node. It is a NamedNodeMap, not an Array, so it has no Array methods and the Attr nodes' indexes may differ among browsers. To be more specific, attributes is a key/value pair of strings that represents any information regarding that attribute.
   */
  attributes: NamedNodeMap;

  /**
   * The read-only **`classList`** property of the Element interface contains a live DOMTokenList collection representing the class attribute of the element. This can then be used to manipulate the class list.
   */
  classList: DOMTokenList;

  /**
   * The **`className`** property of the Element interface gets and sets the value of the class attribute of the specified element.
   */
  className: string;

  /**
   * The **`clientHeight`** read-only property of the Element interface is zero for elements with no CSS or inline layout boxes; otherwise, it's the inner height of an element in pixels. It includes padding but excludes borders, margins, and horizontal scrollbars (if present).
   */
  clientHeight: number;

  /**
   * The **`clientLeft`** read-only property of the Element interface returns the width of the left border of an element in pixels. It includes the width of the vertical scrollbar if the text direction of the element is right-to-left and if there is an overflow causing a left vertical scrollbar to be rendered. clientLeft does not include the left margin or the left padding.
   */
  clientLeft: number;

  /**
   * The **`clientTop`** read-only property of the Element interface returns the width of the top border of an element in pixels.
   */
  clientTop: number;

  /**
   * The **`clientWidth`** read-only property of the Element interface is zero for inline elements and elements with no CSS; otherwise, it's the inner width of an element in pixels. It includes padding but excludes borders, margins, and vertical scrollbars (if present).
   */
  clientWidth: number;

  /**
   * The **`currentCSSZoom`** read-only property of the Element interface provides the "effective" CSS zoom of an element, taking into account the zoom applied to the element and all its parent elements.
   */
  currentCSSZoom: number;

  /**
   * The `customElementRegistry` read-only property of the `Element` interface returns the `CustomElementRegistry` object associated with this element, or `null` if one has not been set.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/customElementRegistry)
   */
  customElementRegistry: CustomElementRegistry | null;

  /**
   * The **`id`** property of the Element interface represents the element's identifier, reflecting the id global attribute.
   */
  id: string;

  /**
   * The **`innerHTML`** property of the Element interface gets or sets the HTML or XML markup contained within the element, omitting any shadow roots in both cases.
   */
  innerHTML: string;

  /**
   * The **`Element.localName`** read-only property returns the local part of the qualified name of an element.
   */
  localName: string;

  /**
   * The **`Element.namespaceURI`** read-only property returns the namespace URI of the element, or null if the element is not in a namespace.
   */
  namespaceURI: string | null;

  /**
   * Assign a callback for the `fullscreenchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/fullscreenchange_event)
   */
  onfullscreenchange: ((this: Element, ev: Event) => any) | null;

  /**
   * Assign a callback for the `fullscreenerror` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/fullscreenerror_event)
   */
  onfullscreenerror: ((this: Element, ev: Event) => any) | null;

  /**
   * The **`outerHTML`** attribute of the Element interface gets or sets the HTML or XML markup of the element and its descendants, omitting any shadow roots in both cases.
   */
  outerHTML: string;

  /**
   * Required owner document for `Element`. Pass to `HTMLSlotElement.assign()` and `getComputedStyle()`.
   */
  ownerDocument: Document;

  /**
   * The read-only **`part`** property of the Element interface contains a DOMTokenList object representing the part identifier(s) of the element. It reflects the element's part content attribute. These can be used to style parts of a shadow DOM, via the ::part pseudo-element.
   */
  part: DOMTokenList;

  /**
   * The **`Element.prefix`** read-only property returns the namespace prefix of the specified element, or null if no prefix is specified.
   */
  prefix: string | null;

  /**
   * The **`scrollHeight`** read-only property of the Element interface is a measurement of the height of an element's content, including content not visible on the screen due to overflow.
   */
  scrollHeight: number;

  /**
   * The **`scrollLeft`** property of the Element interface gets or sets the number of pixels by which an element's content is scrolled from its left edge. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number.
   */
  scrollLeft: number;

  /**
   * The **`scrollTop`** property of the Element interface gets or sets the number of pixels by which an element's content is scrolled from its top edge. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number.
   */
  scrollTop: number;

  /**
   * The **`scrollWidth`** read-only property of the Element interface is a measurement of the width of an element's content, including content not visible on the screen due to overflow.
   */
  scrollWidth: number;

  /**
   * The **`Element.shadowRoot`** read-only property represents the shadow root hosted by the element.
   */
  shadowRoot: ShadowRoot | null;

  /**
   * The **`slot`** property of the Element interface returns the name of the shadow DOM slot the element is inserted in.
   */
  slot: string;

  /**
   * The **`tagName`** read-only property of the Element interface returns the tag name of the element on which it's called.
   */
  tagName: string;

  /**
   * The **`Element.attachShadow()`** method attaches a shadow DOM tree to the specified element and returns a reference to its ShadowRoot.
   */
  attachShadow(init: ShadowRootInit): ShadowRoot;

  /**
   * The **`checkVisibility()`** method of the Element interface checks whether the element is visible.
   */
  checkVisibility(options?: CheckVisibilityOptions): boolean;

  /**
   * The **`closest()`** method of the Element interface traverses the element and its parents (heading toward the document root) until it finds a node that matches the specified CSS selector.
   */
  closest(selector: K): HTMLElementTagNameMap[K] | null;

  /**
   * The `closest()` method of the `Element` interface traverses the element and its parents (heading toward the document root) until it finds a node that matches the specified CSS selector.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/closest)
   */
  closest(selector: K): SVGElementTagNameMap[K] | null;

  /**
   * The `closest()` method of the `Element` interface traverses the element and its parents (heading toward the document root) until it finds a node that matches the specified CSS selector.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/closest)
   */
  closest(selector: K): MathMLElementTagNameMap[K] | null;

  /**
   * The `closest()` method of the `Element` interface traverses the element and its parents (heading toward the document root) until it finds a node that matches the specified CSS selector.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/closest)
   */
  closest(selectors: string): E | null;

  /**
   * The **`computedStyleMap()`** method of the Element interface returns a StylePropertyMapReadOnly interface which provides a read-only representation of a CSS declaration block that is an alternative to CSSStyleDeclaration.
   */
  computedStyleMap(): StylePropertyMapReadOnly;

  /**
   * The **`getAttribute()`** method of the Element interface returns the value of a specified attribute on the element.
   */
  getAttribute(qualifiedName: string): string | null;

  /**
   * The **`getAttributeNS()`** method of the Element interface returns the string value of the attribute with the specified namespace and name. If the named attribute does not exist, the value returned will either be null or "" (the empty string); see Notes for details.
   */
  getAttributeNS(namespace: string | null, localName: string): string | null;

  /**
   * The **`getAttributeNames()`** method of the Element interface returns the attribute names of the element as an Array of strings. If the element has no attributes it returns an empty array.
   */
  getAttributeNames(): string[];

  /**
   * Returns the specified attribute of the specified element, as an Attr node.
   */
  getAttributeNode(qualifiedName: string): Attr | null;

  /**
   * The **`getAttributeNodeNS()`** method of the Element interface returns the namespaced Attr node of an element.
   */
  getAttributeNodeNS(namespace: string | null, localName: string): Attr | null;

  /**
   * The **`Element.getBoundingClientRect()`** method returns a DOMRect object providing information about the size of an element and its position relative to the viewport.
   */
  getBoundingClientRect(): DOMRect;

  /**
   * The **`getClientRects()`** method of the Element interface returns a collection of DOMRect objects that indicate the bounding rectangles for each CSS border box in a client.
   */
  getClientRects(): DOMRectList;

  /**
   * The Element method **`getElementsByClassName()`** returns a live HTMLCollection which contains every descendant element which has the specified class name or names.
   */
  getElementsByClassName(classNames: string): HTMLCollectionOf<Element>;

  /**
   * The **`Element.getElementsByTagName()`** method returns a live HTMLCollection of elements with the given tag name.
   */
  getElementsByTagName(qualifiedName: K): HTMLCollectionOf<HTMLElementTagNameMap[K]>;

  /**
   * The `Element.getElementsByTagName()` method returns a live `HTMLCollection` of elements with the given tag name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/getElementsByTagName)
   */
  getElementsByTagName(qualifiedName: K): HTMLCollectionOf<SVGElementTagNameMap[K]>;

  /**
   * The `Element.getElementsByTagName()` method returns a live `HTMLCollection` of elements with the given tag name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/getElementsByTagName)
   */
  getElementsByTagName(qualifiedName: K): HTMLCollectionOf<MathMLElementTagNameMap[K]>;

  /**
   * The `Element.getElementsByTagName()` method returns a live `HTMLCollection` of elements with the given tag name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/getElementsByTagName)
   */
  getElementsByTagName(qualifiedName: K): HTMLCollectionOf<HTMLElementDeprecatedTagNameMap[K]>;

  /**
   * The `Element.getElementsByTagName()` method returns a live `HTMLCollection` of elements with the given tag name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/getElementsByTagName)
   */
  getElementsByTagName(qualifiedName: string): HTMLCollectionOf<Element>;

  /**
   * The **`Element.getElementsByTagNameNS()`** method returns a live HTMLCollection of elements with the given tag name belonging to the given namespace. It is similar to Document.getElementsByTagNameNS, except that its search is restricted to descendants of the specified element.
   */
  getElementsByTagNameNS(namespaceURI: "http://www.w3.org/1999/xhtml", localName: string): HTMLCollectionOf<HTMLElement>;

  /**
   * The `Element.getElementsByTagNameNS()` method returns a live `HTMLCollection` of elements with the given tag name belonging to the given namespace. It is similar to `Document.getElementsByTagNameNS`, except that its search is restricted to descendants of the specified element.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/getElementsByTagNameNS)
   */
  getElementsByTagNameNS(namespaceURI: "http://www.w3.org/2000/svg", localName: string): HTMLCollectionOf<SVGElement>;

  /**
   * The `Element.getElementsByTagNameNS()` method returns a live `HTMLCollection` of elements with the given tag name belonging to the given namespace. It is similar to `Document.getElementsByTagNameNS`, except that its search is restricted to descendants of the specified element.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/getElementsByTagNameNS)
   */
  getElementsByTagNameNS(namespaceURI: "http://www.w3.org/1998/Math/MathML", localName: string): HTMLCollectionOf<MathMLElement>;

  /**
   * The `Element.getElementsByTagNameNS()` method returns a live `HTMLCollection` of elements with the given tag name belonging to the given namespace. It is similar to `Document.getElementsByTagNameNS`, except that its search is restricted to descendants of the specified element.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/getElementsByTagNameNS)
   */
  getElementsByTagNameNS(namespace: string | null, localName: string): HTMLCollectionOf<Element>;

  /**
   * The **`getHTML()`** method of the Element interface is used to serialize an element's DOM to an HTML string.
   */
  getHTML(options?: GetHTMLOptions): string;

  /**
   * The **`Element.hasAttribute()`** method returns a Boolean value indicating whether the specified element has the specified attribute or not.
   */
  hasAttribute(qualifiedName: string): boolean;

  /**
   * The **`hasAttributeNS()`** method of the Element interface returns a boolean value indicating whether the current element has the specified attribute with the specified namespace.
   */
  hasAttributeNS(namespace: string | null, localName: string): boolean;

  /**
   * The **`hasAttributes()`** method of the Element interface returns a boolean value indicating whether the current element has any attributes or not.
   */
  hasAttributes(): boolean;

  /**
   * The **`hasPointerCapture()`** method of the Element interface checks whether the element on which it is invoked has pointer capture for the pointer identified by the given pointer ID.
   */
  hasPointerCapture(pointerId: number): boolean;

  /**
   * The **`insertAdjacentElement()`** method of the Element interface inserts a given element node at a given position relative to the element it is invoked upon.
   */
  insertAdjacentElement(where: InsertPosition, element: Element): Element | null;

  /**
   * The **`insertAdjacentHTML()`** method of the Element interface parses the specified input as HTML or XML and inserts the resulting nodes into the DOM tree at a specified position.
   */
  insertAdjacentHTML(position: InsertPosition, string: string): void;

  /**
   * The **`insertAdjacentText()`** method of the Element interface, given a relative position and a string, inserts a new text node at the given position relative to the element it is called from.
   */
  insertAdjacentText(where: InsertPosition, data: string): void;

  /**
   * The **`matches()`** method of the Element interface tests whether the element would be selected by the specified CSS selector.
   */
  matches(selectors: K): this is HTMLElementTagNameMap[K];

  /**
   * The `matches()` method of the `Element` interface tests whether the element would be selected by the specified CSS selector.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/matches)
   */
  matches(selectors: K): this is SVGElementTagNameMap[K];

  /**
   * The `matches()` method of the `Element` interface tests whether the element would be selected by the specified CSS selector.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/matches)
   */
  matches(selectors: K): this is MathMLElementTagNameMap[K];

  /**
   * The `matches()` method of the `Element` interface tests whether the element would be selected by the specified CSS selector.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/matches)
   */
  matches(selectors: string): boolean;

  /**
   * The **`releasePointerCapture()`** method of the Element interface releases (stops) pointer capture that was previously set for a specific (PointerEvent) pointer.
   */
  releasePointerCapture(pointerId: number): void;

  /**
   * The Element method **`removeAttribute()`** removes the attribute with the specified name from the element.
   */
  removeAttribute(qualifiedName: string): void;

  /**
   * The **`removeAttributeNS()`** method of the Element interface removes the specified attribute with the specified namespace from an element.
   */
  removeAttributeNS(namespace: string | null, localName: string): void;

  /**
   * The **`removeAttributeNode()`** method of the Element interface removes the specified Attr node from the element.
   */
  removeAttributeNode(attr: Attr): Attr;

  /**
   * The **`Element.requestFullscreen()`** method issues an asynchronous request to make the element be displayed in fullscreen mode.
   */
  requestFullscreen(options?: FullscreenOptions): Promise<void>;

  /**
   * The **`requestPointerLock()`** method of the Element interface lets you asynchronously ask for the pointer to be locked on the given element.
   */
  requestPointerLock(options?: PointerLockOptions): Promise<void>;

  /**
   * The **`scroll()`** method of the Element interface scrolls the element to a particular set of coordinates inside a given element.
   */
  scroll(options?: ScrollToOptions): void;

  /**
   * The `scroll()` method of the `Element` interface scrolls to a particular set of coordinates inside a given element.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/scroll)
   */
  scroll(x: number, y: number): void;

  /**
   * The **`scrollBy()`** method of the Element interface scrolls an element by the given amount.
   */
  scrollBy(options?: ScrollToOptions): void;

  /**
   * The `scrollBy()` method of the `Element` interface scrolls an element by the given amount.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/scrollBy)
   */
  scrollBy(x: number, y: number): void;

  /**
   * The Element interface's **`scrollIntoView()`** method scrolls the element's ancestor containers such that the element on which scrollIntoView() is called is visible to the user.
   */
  scrollIntoView(arg?: boolean | ScrollIntoViewOptions): void;

  /**
   * The **`scrollTo()`** method of the Element interface scrolls to a particular set of coordinates inside a given element.
   */
  scrollTo(options?: ScrollToOptions): void;

  /**
   * The `scrollTo()` method of the `Element` interface scrolls to a particular set of coordinates inside a given element.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Element/scrollTo)
   */
  scrollTo(x: number, y: number): void;

  /**
   * The **`setAttribute()`** method of the Element interface sets the value of an attribute on the specified element. If the attribute already exists, the value is updated; otherwise a new attribute is added with the specified name and value.
   */
  setAttribute(qualifiedName: string, value: string): void;

  /**
   * The **`setAttributeNS()`** method of the Element interface adds a new attribute or changes the value of an attribute with the given namespace and name.
   */
  setAttributeNS(namespace: string | null, qualifiedName: string, value: string): void;

  /**
   * The **`setAttributeNode()`** method of the Element interface adds a new Attr node to the specified element.
   */
  setAttributeNode(attr: Attr): Attr | null;

  /**
   * The **`setAttributeNodeNS()`** method of the Element interface adds a new namespaced Attr node to an element.
   */
  setAttributeNodeNS(attr: Attr): Attr | null;

  /**
   * The **`setHTMLUnsafe()`** method of the Element interface is used to parse HTML input into a DocumentFragment, optionally filtering out unwanted elements and attributes, and those that don't belong in the context, and then using it to replace the element's subtree in the DOM.
   */
  setHTMLUnsafe(html: string): void;

  /**
   * The **`setPointerCapture()`** method of the Element interface is used to designate a specific element as the capture target of future pointer events. Subsequent events for the pointer will be targeted at the capture element until capture is released (via Element.releasePointerCapture() or the pointerup event is fired).
   */
  setPointerCapture(pointerId: number): void;

  /**
   * The **`toggleAttribute()`** method of the Element interface toggles a Boolean attribute (removing it if it is present and adding it if it is not present) on the given element.
   */
  toggleAttribute(qualifiedName: string, force?: boolean): boolean;

  /**
   * Webkit matches selector on `Element`. Returns `boolean`.
   */
  webkitMatchesSelector(selectors: string): boolean;

  /**
   * The `textContent` property of the `Node` interface represents the text content of the node and its descendants.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Node/textContent)
   */
  textContent: string;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: Element, ev: ElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: Element, ev: ElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `Element`. Use it to inspect the instance API.
   */
  static prototype: Element;

  /**
   * Construct an instance with `new Element()`.
   *
   * **`Element`** is the most general base class from which all element objects (i.e., objects that represent elements) in a Document inherit. It only has methods and properties common to all kinds of elements. More specific classes inherit from Element.
   */
  constructor();
}
