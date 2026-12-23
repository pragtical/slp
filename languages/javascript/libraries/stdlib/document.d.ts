/**
 * The **`Document`** interface represents any web page loaded in the browser and serves as an entry point into the web page's content, which is the DOM tree.
 */
declare const document: Node & DocumentOrShadowRoot & FontFaceSource & GlobalEventHandlers & NonElementParentNode & ParentNode & XPathEvaluatorBase & {

  /**
   * The **`URL`** read-only property of the Document interface returns the document location as a string.
   */
  URL: string;

  /**
   * The **`activeViewTransition`** read-only property of the Document interface returns a ViewTransition instance representing the view transition currently active on the document.
   */
  activeViewTransition: ViewTransition | null;

  /**
   * Returns or sets the color of an active link in the document body. A link is active during the time between mousedown and mouseup events.
   */
  alinkColor: string;

  /**
   * The Document interface's read-only **`all`** property returns an HTMLAllCollection rooted at the document node.
   */
  all: HTMLAllCollection;

  /**
   * The **`anchors`** read-only property of the Document interface returns a list of all of the anchors in the document.
   */
  anchors: HTMLCollectionOf<HTMLAnchorElement>;

  /**
   * The **`applets`** property of the Document returns an empty HTMLCollection. This property is kept only for compatibility reasons; in older versions of browsers, it returned a list of the applets within a document.
   */
  applets: HTMLCollection;

  /**
   * The deprecated **`bgColor`** property gets or sets the background color of the current document.
   */
  bgColor: string;

  /**
   * The **`Document.body`** property represents the <body> or <frameset> node of the current document, or null if no such element exists.
   */
  body: HTMLElement;

  /**
   * The **`Document.characterSet`** read-only property returns the character encoding of the document that it's currently rendered with.
   */
  characterSet: string;

  /**
   * Charset for `document`. Read the property as `string`.
   */
  charset: string;

  /**
   * The **`Document.compatMode`** read-only property indicates whether the document is rendered in Quirks mode or Standards mode.
   */
  compatMode: string;

  /**
   * The **`Document.contentType`** read-only property returns the MIME type that the document is being rendered as. This may come from HTTP headers or other sources of MIME information, and might be affected by automatic type conversions performed by either the browser or extensions.
   */
  contentType: string;

  /**
   * The Document property **`cookie`** lets you read and write cookies associated with the document. It serves as a getter and setter for the actual values of the cookies.
   */
  cookie: string;

  /**
   * The **`Document.currentScript`** property returns the <script> element whose script is currently being processed and isn't a JavaScript module. (For modules use import.meta instead.)
   */
  currentScript: HTMLOrSVGScriptElement | null;

  /**
   * In browsers, **`document.defaultView`** returns the window object associated with a document, or null if none is available.
   */
  defaultView: (WindowProxy & typeof globalThis) | null;

  /**
   * **`document.designMode`** controls whether the entire document is editable. Valid values are "on" and "off". According to the specification, this property is meant to default to "off". Firefox follows this standard. The earlier versions of Chrome and IE default to "inherit". Starting in Chrome 43, the default is "off" and "inherit" is no longer supported. In IE6-10, the value is capitalized.
   */
  designMode: string;

  /**
   * The **`Document.dir`** property is a string representing the directionality of the text of the document, whether left to right (default) or right to left. Possible values are 'rtl', right to left, and 'ltr', left to right.
   */
  dir: string;

  /**
   * The **`doctype`** read-only property of the Document interface is a DocumentType object representing the Document Type Declaration (DTD) associated with the current document.
   */
  doctype: DocumentType | null;

  /**
   * The **`documentElement`** read-only property of the Document interface returns the Element that is the root element of the document (for example, the <html> element for HTML documents).
   */
  documentElement: HTMLElement;

  /**
   * The **`documentURI`** read-only property of the Document interface returns the document location as a string.
   */
  documentURI: string;

  /**
   * The **`domain`** property of the Document interface gets/sets the domain portion of the origin of the current document, as used by the same-origin policy.
   */
  domain: string;

  /**
   * The **`embeds`** read-only property of the Document interface returns a list of the embedded <embed> elements within the current document.
   */
  embeds: HTMLCollectionOf<HTMLEmbedElement>;

  /**
   * **`fgColor`** gets/sets the foreground color, or text color, of the current document.
   */
  fgColor: string;

  /**
   * The **`forms`** read-only property of the Document interface returns an HTMLCollection listing all the <form> elements contained in the document.
   */
  forms: HTMLCollectionOf<HTMLFormElement>;

  /**
   * The **`fragmentDirective`** read-only property of the Document interface returns the FragmentDirective for the current document.
   */
  fragmentDirective: FragmentDirective;

  /**
   * The obsolete Document interface's **`fullscreen`** read-only property reports whether or not the document is currently displaying content in fullscreen mode.
   */
  fullscreen: boolean;

  /**
   * The read-only **`fullscreenEnabled`** property on the Document interface indicates whether or not fullscreen mode is available.
   */
  fullscreenEnabled: boolean;

  /**
   * The **`head`** read-only property of the Document interface returns the <head> element of the current document.
   */
  head: HTMLHeadElement;

  /**
   * The **`Document.hidden`** read-only property returns a Boolean value indicating if the page is considered hidden or not.
   */
  hidden: boolean;

  /**
   * The **`images`** read-only property of the Document interface returns a collection of the images in the current HTML document.
   */
  images: HTMLCollectionOf<HTMLImageElement>;

  /**
   * The **`Document.implementation`** property returns a DOMImplementation object associated with the current document.
   */
  implementation: DOMImplementation;

  /**
   * Input encoding for `document`. Read the property as `string`.
   */
  inputEncoding: string;

  /**
   * The **`lastModified`** property of the Document interface returns a string containing the date and local time on which the current document was last modified.
   */
  lastModified: string;

  /**
   * The **`Document.linkColor`** property gets/sets the color of links within the document.
   */
  linkColor: string;

  /**
   * The **`links`** read-only property of the Document interface returns a collection of all <area> elements and <a> elements in a document with a value for the href attribute.
   */
  links: HTMLCollectionOf<HTMLAnchorElement | HTMLAreaElement>;

  /**
   * The read-only **`location`** property of the Document interface returns a Location object, which contains information about the URL of the document and provides methods for changing that URL and loading another URL.
   */
  location: Location;

  /**
   * Assign a callback for the `fullscreenchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/fullscreenchange_event)
   */
  onfullscreenchange: ((this: Document, ev: Event) => any) | null;

  /**
   * Assign a callback for the `fullscreenerror` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/fullscreenerror_event)
   */
  onfullscreenerror: ((this: Document, ev: Event) => any) | null;

  /**
   * Assign a callback for the `pointerlockchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/pointerlockchange_event)
   */
  onpointerlockchange: ((this: Document, ev: Event) => any) | null;

  /**
   * Assign a callback for the `pointerlockerror` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/pointerlockerror_event)
   */
  onpointerlockerror: ((this: Document, ev: Event) => any) | null;

  /**
   * Assign a callback for the `readystatechange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/readystatechange_event)
   */
  onreadystatechange: ((this: Document, ev: Event) => any) | null;

  /**
   * Assign a callback for the `visibilitychange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/visibilitychange_event)
   */
  onvisibilitychange: ((this: Document, ev: Event) => any) | null;

  /**
   * Owner document for `document`. Read the property as `null`.
   */
  ownerDocument: null;

  /**
   * The read-only **`pictureInPictureEnabled`** property of the Document interface indicates whether or not picture-in-picture mode is available.
   */
  pictureInPictureEnabled: boolean;

  /**
   * The **`plugins`** read-only property of the Document interface returns an HTMLCollection object containing one or more HTMLEmbedElements representing the <embed> elements in the current document.
   */
  plugins: HTMLCollectionOf<HTMLEmbedElement>;

  /**
   * The **`Document.readyState`** property describes the loading state of the document. When the value of this property changes, a readystatechange event fires on the document object.
   */
  readyState: DocumentReadyState;

  /**
   * The **`Document.referrer`** property returns the URI of the page that linked to this page.
   */
  referrer: string;

  /**
   * **`Document.rootElement`** returns the Element that is the root element of the document if it is an <svg> element, otherwise null. It is deprecated in favor of Document.documentElement, which returns the root element for all documents.
   */
  rootElement: SVGSVGElement | null;

  /**
   * The **`scripts`** property of the Document interface returns a list of the <script> elements in the document. The returned object is an HTMLCollection.
   */
  scripts: HTMLCollectionOf<HTMLScriptElement>;

  /**
   * The **`scrollingElement`** read-only property of the Document interface returns a reference to the Element that scrolls the document. In standards mode, this is the root element of the document, document.documentElement.
   */
  scrollingElement: Element | null;

  /**
   * The **`timeline`** readonly property of the Document interface represents the default timeline of the current document. This timeline is a special instance of DocumentTimeline.
   */
  timeline: DocumentTimeline;

  /**
   * The **`document.title`** property gets or sets the current title of the document. When present, it defaults to the value of the <title>.
   */
  title: string;

  /**
   * The **`Document.visibilityState`** read-only property returns the visibility of the document. It can be used to check whether the document is in the background or in a minimized window, or is otherwise not visible to the user.
   */
  visibilityState: DocumentVisibilityState;

  /**
   * The **`Document.vlinkColor`** property gets/sets the color of links that the user has visited in the document.
   */
  vlinkColor: string;

  /**
   * **`Document.adoptNode()`** transfers a node from another document into the method's document. The adopted node and its subtree are removed from their original document (if any), and their ownerDocument is changed to the current document. The node can then be inserted into the current document.
   */
  adoptNode(node: T): T;

  /**
   * Capture events on `document`. Invoke on an existing instance.
   */
  captureEvents(): void;

  /**
   * The **`caretPositionFromPoint()`** method of the Document interface returns a CaretPosition object, containing the DOM node, along with the caret and caret's character offset within that node.
   */
  caretPositionFromPoint(x: number, y: number, options?: CaretPositionFromPointOptions): CaretPosition | null;

  /**
   * The **`caretRangeFromPoint()`** method of the Document interface returns a Range object for the document fragment under the specified coordinates.
   */
  caretRangeFromPoint(x: number, y: number): Range | null;

  /**
   * The **`Document.clear()`** method does nothing, but doesn't raise any error.
   */
  clear(): void;

  /**
   * The **`Document.close()`** method finishes writing to a document, opened with Document.open().
   */
  close(): void;

  /**
   * The **`Document.createAttribute()`** method creates a new attribute node, and returns it. The object created is a node implementing the Attr interface. The DOM does not enforce what sort of attributes can be added to a particular element in this manner.
   */
  createAttribute(localName: string): Attr;

  /**
   * The **`Document.createAttributeNS()`** method creates a new attribute node with the specified namespace URI and qualified name, and returns it. The object created is a node implementing the Attr interface. The DOM does not enforce what sort of attributes can be added to a particular element in this manner.
   */
  createAttributeNS(namespace: string | null, qualifiedName: string): Attr;

  /**
   * **`createCDATASection()`** creates a new CDATA section node, and returns it.
   */
  createCDATASection(data: string): CDATASection;

  /**
   * **`createComment()`** creates a new comment node, and returns it.
   */
  createComment(data: string): Comment;

  /**
   * Creates a new empty DocumentFragment into which DOM nodes can be added to build an offscreen DOM tree.
   */
  createDocumentFragment(): DocumentFragment;

  /**
   * In an HTML document, the **`document.createElement()`** method creates the HTML element specified by localName, or an HTMLUnknownElement if localName isn't recognized.
   */
  createElement(tagName: K, options?: ElementCreationOptions): HTMLElementTagNameMap[K];

  /**
   * The `createElement()` method of the `Document` interface creates a new `HTMLElement` that has the specified `localName`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/createElement)
   */
  createElement(tagName: K, options?: ElementCreationOptions): HTMLElementDeprecatedTagNameMap[K];

  /**
   * The `createElement()` method of the `Document` interface creates a new `HTMLElement` that has the specified `localName`.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/createElement)
   */
  createElement(tagName: string, options?: ElementCreationOptions): HTMLElement;

  /**
   * Creates an element with the specified namespace URI and qualified name.
   */
  createElementNS(namespaceURI: "http://www.w3.org/1999/xhtml", qualifiedName: string): HTMLElement;

  /**
   * The `createElementNS()` method of the `Document` interface creates a new element with the specified namespace URI and qualified name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/createElementNS)
   */
  createElementNS(namespaceURI: "http://www.w3.org/2000/svg", qualifiedName: K): SVGElementTagNameMap[K];

  /**
   * The `createElementNS()` method of the `Document` interface creates a new element with the specified namespace URI and qualified name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/createElementNS)
   */
  createElementNS(namespaceURI: "http://www.w3.org/2000/svg", qualifiedName: string): SVGElement;

  /**
   * The `createElementNS()` method of the `Document` interface creates a new element with the specified namespace URI and qualified name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/createElementNS)
   */
  createElementNS(namespaceURI: "http://www.w3.org/1998/Math/MathML", qualifiedName: K): MathMLElementTagNameMap[K];

  /**
   * The `createElementNS()` method of the `Document` interface creates a new element with the specified namespace URI and qualified name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/createElementNS)
   */
  createElementNS(namespaceURI: "http://www.w3.org/1998/Math/MathML", qualifiedName: string): MathMLElement;

  /**
   * The `createElementNS()` method of the `Document` interface creates a new element with the specified namespace URI and qualified name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/createElementNS)
   */
  createElementNS(namespaceURI: string | null, qualifiedName: string, options?: ElementCreationOptions): Element;

  /**
   * The `createElementNS()` method of the `Document` interface creates a new element with the specified namespace URI and qualified name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/createElementNS)
   */
  createElementNS(namespace: string | null, qualifiedName: string, options?: string | ElementCreationOptions): Element;

  /**
   * Creates an event of the type specified. The returned object should be first initialized and can then be passed to EventTarget.dispatchEvent.
   */
  createEvent(eventInterface: "AnimationEvent"): AnimationEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "AnimationPlaybackEvent"): AnimationPlaybackEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "AudioProcessingEvent"): AudioProcessingEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "BeforeUnloadEvent"): BeforeUnloadEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "BlobEvent"): BlobEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "ClipboardEvent"): ClipboardEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "CloseEvent"): CloseEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "CommandEvent"): CommandEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "CompositionEvent"): CompositionEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "ContentVisibilityAutoStateChangeEvent"): ContentVisibilityAutoStateChangeEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "CookieChangeEvent"): CookieChangeEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "CustomEvent"): CustomEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "DeviceMotionEvent"): DeviceMotionEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "DeviceOrientationEvent"): DeviceOrientationEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "DragEvent"): DragEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "ErrorEvent"): ErrorEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "Event"): Event;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "Events"): Event;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "FocusEvent"): FocusEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "FontFaceSetLoadEvent"): FontFaceSetLoadEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "FormDataEvent"): FormDataEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "GPUUncapturedErrorEvent"): GPUUncapturedErrorEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "GamepadEvent"): GamepadEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "HashChangeEvent"): HashChangeEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "IDBVersionChangeEvent"): IDBVersionChangeEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "InputEvent"): InputEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "KeyboardEvent"): KeyboardEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "MIDIConnectionEvent"): MIDIConnectionEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "MIDIMessageEvent"): MIDIMessageEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "MediaEncryptedEvent"): MediaEncryptedEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "MediaKeyMessageEvent"): MediaKeyMessageEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "MediaQueryListEvent"): MediaQueryListEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "MediaStreamTrackEvent"): MediaStreamTrackEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "MessageEvent"): MessageEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "MouseEvent"): MouseEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "MouseEvents"): MouseEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "NavigateEvent"): NavigateEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "NavigationCurrentEntryChangeEvent"): NavigationCurrentEntryChangeEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "OfflineAudioCompletionEvent"): OfflineAudioCompletionEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "PageRevealEvent"): PageRevealEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "PageSwapEvent"): PageSwapEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "PageTransitionEvent"): PageTransitionEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "PaymentMethodChangeEvent"): PaymentMethodChangeEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "PaymentRequestUpdateEvent"): PaymentRequestUpdateEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "PictureInPictureEvent"): PictureInPictureEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "PointerEvent"): PointerEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "PopStateEvent"): PopStateEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "ProgressEvent"): ProgressEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "PromiseRejectionEvent"): PromiseRejectionEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "RTCDTMFToneChangeEvent"): RTCDTMFToneChangeEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "RTCDataChannelEvent"): RTCDataChannelEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "RTCErrorEvent"): RTCErrorEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "RTCPeerConnectionIceErrorEvent"): RTCPeerConnectionIceErrorEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "RTCPeerConnectionIceEvent"): RTCPeerConnectionIceEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "RTCTrackEvent"): RTCTrackEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "SecurityPolicyViolationEvent"): SecurityPolicyViolationEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "SpeechRecognitionErrorEvent"): SpeechRecognitionErrorEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "SpeechRecognitionEvent"): SpeechRecognitionEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "SpeechSynthesisErrorEvent"): SpeechSynthesisErrorEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "SpeechSynthesisEvent"): SpeechSynthesisEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "StorageEvent"): StorageEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "SubmitEvent"): SubmitEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "TaskPriorityChangeEvent"): TaskPriorityChangeEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "TextEvent"): TextEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "ToggleEvent"): ToggleEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "TouchEvent"): TouchEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "TrackEvent"): TrackEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "TransitionEvent"): TransitionEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "UIEvent"): UIEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "UIEvents"): UIEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "WebGLContextEvent"): WebGLContextEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: "WheelEvent"): WheelEvent;

  /**
   * Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.
   */
  createEvent(eventInterface: string): Event;

  /**
   * The **`Document.createNodeIterator()`** method returns a new NodeIterator object.
   */
  createNodeIterator(root: Node, whatToShow?: number, filter?: NodeFilter | null): NodeIterator;

  /**
   * **`createProcessingInstruction()`** generates a new processing instruction node and returns it.
   */
  createProcessingInstruction(target: string, data: string): ProcessingInstruction;

  /**
   * The **`Document.createRange()`** method returns a new Range object whose start and end are offset 0 of the Document object on which it was called.
   */
  createRange(): Range;

  /**
   * Creates a new Text node. This method can be used to escape HTML characters.
   */
  createTextNode(data: string): Text;

  /**
   * The **`Document.createTreeWalker()`** creator method returns a newly created TreeWalker object.
   */
  createTreeWalker(root: Node, whatToShow?: number, filter?: NodeFilter | null): TreeWalker;

  /**
   * The **`execCommand`** method implements multiple different commands. Some of them provide access to the clipboard, while others are for editing form inputs, contenteditable elements or entire documents (when switched to design mode).
   */
  execCommand(commandId: string, showUI?: boolean, value?: string): boolean;

  /**
   * The Document method **`exitFullscreen()`** requests that the element on this document which is currently being presented in fullscreen mode be taken out of fullscreen mode, restoring the previous state of the screen. This usually reverses the effects of a previous call to Element.requestFullscreen().
   */
  exitFullscreen(): Promise<void>;

  /**
   * The **`exitPictureInPicture()`** method of the Document interface requests that a video contained in this document, which is currently floating, be taken out of picture-in-picture mode, restoring the previous state of the screen. This usually reverses the effects of a previous call to HTMLVideoElement.requestPictureInPicture().
   */
  exitPictureInPicture(): Promise<void>;

  /**
   * The **`exitPointerLock()`** method of the Document interface asynchronously releases a pointer lock previously requested through Element.requestPointerLock.
   */
  exitPointerLock(): void;

  /**
   * The **`getElementById()`** method of the Document interface returns an Element object representing the element whose id property matches the specified string. Since element IDs are required to be unique if specified, they're a useful way to get access to a specific element quickly.
   */
  getElementById(elementId: string): HTMLElement | null;

  /**
   * The **`getElementsByClassName`** method of Document interface returns an array-like object of all child elements which have all of the given class name(s).
   */
  getElementsByClassName(classNames: string): HTMLCollectionOf<Element>;

  /**
   * The **`getElementsByName()`** method of the Document object returns a NodeList Collection of elements with a given name attribute in the document.
   */
  getElementsByName(elementName: string): NodeListOf<HTMLElement>;

  /**
   * The **`getElementsByTagName`** method of Document interface returns an HTMLCollection of elements with the given tag name.
   */
  getElementsByTagName(qualifiedName: K): HTMLCollectionOf<HTMLElementTagNameMap[K]>;

  /**
   * The `getElementsByTagName` method of `Document` interface returns an `HTMLCollection` of elements with the given tag name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/getElementsByTagName)
   */
  getElementsByTagName(qualifiedName: K): HTMLCollectionOf<SVGElementTagNameMap[K]>;

  /**
   * The `getElementsByTagName` method of `Document` interface returns an `HTMLCollection` of elements with the given tag name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/getElementsByTagName)
   */
  getElementsByTagName(qualifiedName: K): HTMLCollectionOf<MathMLElementTagNameMap[K]>;

  /**
   * The `getElementsByTagName` method of `Document` interface returns an `HTMLCollection` of elements with the given tag name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/getElementsByTagName)
   */
  getElementsByTagName(qualifiedName: K): HTMLCollectionOf<HTMLElementDeprecatedTagNameMap[K]>;

  /**
   * The `getElementsByTagName` method of `Document` interface returns an `HTMLCollection` of elements with the given tag name.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/getElementsByTagName)
   */
  getElementsByTagName(qualifiedName: string): HTMLCollectionOf<Element>;

  /**
   * Returns a list of elements with the given tag name belonging to the given namespace. The complete document is searched, including the root node.
   */
  getElementsByTagNameNS(namespaceURI: "http://www.w3.org/1999/xhtml", localName: string): HTMLCollectionOf<HTMLElement>;

  /**
   * Returns a list of elements with the given tag name belonging to the given namespace. The complete document is searched, including the root node.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/getElementsByTagNameNS)
   */
  getElementsByTagNameNS(namespaceURI: "http://www.w3.org/2000/svg", localName: string): HTMLCollectionOf<SVGElement>;

  /**
   * Returns a list of elements with the given tag name belonging to the given namespace. The complete document is searched, including the root node.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/getElementsByTagNameNS)
   */
  getElementsByTagNameNS(namespaceURI: "http://www.w3.org/1998/Math/MathML", localName: string): HTMLCollectionOf<MathMLElement>;

  /**
   * Returns a list of elements with the given tag name belonging to the given namespace. The complete document is searched, including the root node.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Document/getElementsByTagNameNS)
   */
  getElementsByTagNameNS(namespace: string | null, localName: string): HTMLCollectionOf<Element>;

  /**
   * The **`getSelection()`** method of the Document interface returns the Selection object associated with this document, representing the range of text selected by the user, or the current position of the caret.
   */
  getSelection(): Selection | null;

  /**
   * The **`hasFocus()`** method of the Document interface returns a boolean value indicating whether the document or any element inside the document has focus. This method can be used to determine whether the active element in a document has focus.
   */
  hasFocus(): boolean;

  /**
   * The **`hasStorageAccess()`** method of the Document interface returns a Promise that resolves with a boolean value indicating whether the document has access to third-party, unpartitioned cookies.
   */
  hasStorageAccess(): Promise<boolean>;

  /**
   * The **`importNode()`** method of the Document interface creates a copy of a Node or DocumentFragment from another document, to be inserted into the current document later.
   */
  importNode(node: T, options?: boolean | ImportNodeOptions): T;

  /**
   * The **`Document.open()`** method opens a document for writing.
   */
  open(unused1?: string, unused2?: string): Document;

  /**
   * The **`Document.open()`** method opens a document for writing.
   */
  open(url: string | URL, name: string, features: string): WindowProxy | null;

  /**
   * The **`Document.queryCommandEnabled()`** method reports whether or not the specified editor command is enabled by the browser.
   */
  queryCommandEnabled(commandId: string): boolean;

  /**
   * Query command indeterm on `document`. Returns `boolean`.
   */
  queryCommandIndeterm(commandId: string): boolean;

  /**
   * The **`queryCommandState()`** method will tell you if the current selection has a certain Document.execCommand() command applied.
   */
  queryCommandState(commandId: string): boolean;

  /**
   * The **`Document.queryCommandSupported()`** method reports whether or not the specified editor command is supported by the browser.
   */
  queryCommandSupported(commandId: string): boolean;

  /**
   * Query command value on `document`. Returns `string`.
   */
  queryCommandValue(commandId: string): string;

  /**
   * Release events on `document`. Invoke on an existing instance.
   */
  releaseEvents(): void;

  /**
   * The **`requestStorageAccess()`** method of the Document interface allows content loaded in a third-party context (i.e., embedded in an <iframe>) to request access to third-party cookies and unpartitioned state. This is relevant to user agents that, by default, block access to third-party, unpartitioned cookies to improve privacy (e.g., to prevent tracking), and is part of the Storage Access API.
   */
  requestStorageAccess(): Promise<void>;

  /**
   * The **`startViewTransition()`** method of the Document interface starts a new same-document (SPA) view transition and returns a ViewTransition object to represent it.
   */
  startViewTransition(callbackOptions?: ViewTransitionUpdateCallback | StartViewTransitionOptions): ViewTransition;

  /**
   * The **`write()`** method of the Document interface writes text in one or more TrustedHTML or string parameters to a document stream opened by document.open().
   */
  write(...text: string[]): void;

  /**
   * The **`writeln()`** method of the Document interface writes text in one or more TrustedHTML or string parameters to a document stream opened by document.open(), followed by a newline character.
   */
  writeln(...text: string[]): void;

  /**
   * The `textContent` property of the `Node` interface represents the text content of the node and its descendants.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Node/textContent)
   */
  textContent: null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: Document, ev: DocumentEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: Document, ev: DocumentEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `Document`. Use it to inspect the instance API.
   */
  static prototype: Document;

  /**
   * The **`parseHTMLUnsafe()`** static method of the Document object is used to parse HTML input, optionally filtering unwanted HTML elements and attributes, in order to create a new Document instance.
   */
  static parseHTMLUnsafe(html: string): Document;
};
