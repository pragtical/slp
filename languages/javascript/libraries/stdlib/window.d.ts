/**
 * The **`Window`** interface represents a window containing a DOM document; the document property points to the DOM document loaded in that window.
 */
declare const window: EventTarget & AnimationFrameProvider & GlobalEventHandlers & WindowEventHandlers & WindowLocalStorage & WindowOrWorkerGlobalScope & WindowSessionStorage & {

  /**
   * Client information for `window`. Read the property as `Navigator`.
   */
  clientInformation: Navigator;

  /**
   * The **`Window.closed`** read-only property indicates whether the referenced window is closed or not.
   */
  closed: boolean;

  /**
   * The **`cookieStore`** read-only property of the Window interface returns a reference to the CookieStore object for the current document context. This is an entry point for the Cookie Store API.
   */
  cookieStore: CookieStore;

  /**
   * The **`customElements`** read-only property of the Window interface returns a reference to the CustomElementRegistry object, which can be used to register new custom elements and get information about previously registered custom elements.
   */
  customElements: CustomElementRegistry;

  /**
   * The **`devicePixelRatio`** of Window interface returns the ratio of the resolution in physical pixels to the resolution in CSS pixels for the current display device.
   */
  devicePixelRatio: number;

  /**
   * **`window.document`** returns a reference to the document contained in the window.
   */
  document: Document;

  /**
   * The read-only Window property **`event`** returns the Event which is currently being handled by the site's code. Outside the context of an event handler, the value is always undefined.
   */
  event: Event | undefined;

  /**
   * The **`external`** property of the Window API returns an instance of the External interface, which was intended to contain functions related to adding external search providers to the browser. However, this is now deprecated, and the contained methods are now dummy functions that do nothing as per spec.
   */
  external: External;

  /**
   * The **`Window.frameElement`** property returns the element (such as <iframe> or <object>) in which the window is embedded.
   */
  frameElement: Element | null;

  /**
   * Returns the window itself, which is an array-like object, listing the direct sub-**`frames`** of the current window.
   */
  frames: WindowProxy;

  /**
   * The **`Window.history`** read-only property returns a reference to the History object, which provides an interface for manipulating the browser session history (pages visited in the tab or frame that the current page is loaded in).
   */
  history: History;

  /**
   * The read-only **`innerHeight`** property of the Window interface returns the interior height of the window in pixels, including the height of the horizontal scroll bar, if present.
   */
  innerHeight: number;

  /**
   * The read-only Window property **`innerWidth`** returns the interior width of the window in pixels (that is, the width of the window's layout viewport). That includes the width of the vertical scroll bar, if one is present.
   */
  innerWidth: number;

  /**
   * Returns the number of frames (either <frame> or <iframe> elements) in the window.
   */
  length: number;

  /**
   * The read-only **`location`** property of the Window interface returns a Location object with information about the current location of the document.
   */
  location: Location;

  /**
   * Returns the **`locationbar`** object.
   */
  locationbar: BarProp;

  /**
   * Returns the **`menubar`** object.
   */
  menubar: BarProp;

  /**
   * The **`Window.name`** property gets/sets the name of the window's browsing context.
   */
  name: string;

  /**
   * The **`navigation`** read-only property of the Window interface returns the current window's associated Navigation object.
   */
  navigation: Navigation;

  /**
   * The **`Window.navigator`** read-only property returns a reference to the Navigator object, which has methods and properties about the application running the script.
   */
  navigator: Navigator;

  /**
   * Available only in secure contexts.
   */
  ondevicemotion: ((this: Window, ev: DeviceMotionEvent) => any) | null;

  /**
   * Available only in secure contexts.
   */
  ondeviceorientation: ((this: Window, ev: DeviceOrientationEvent) => any) | null;

  /**
   * Available only in secure contexts.
   */
  ondeviceorientationabsolute: ((this: Window, ev: DeviceOrientationEvent) => any) | null;

  /**
   * Assign a callback for the `orientationchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onorientationchange: ((this: Window, ev: Event) => any) | null;

  /**
   * The Window interface's **`opener`** property returns a reference to the window that opened the window, either with open(), or by navigating a link with a target attribute.
   */
  opener: any;

  /**
   * Returns the **`orientation`** in degrees (in 90-degree increments) of the viewport relative to the device's natural orientation.
   */
  orientation: number;

  /**
   * The **`originAgentCluster`** read-only property of the Window interface returns true if this window belongs to an origin-keyed agent cluster: this means that the operating system has provided dedicated resources (for example an operating system process) to this window's origin that are not shared with windows from other origins.
   */
  originAgentCluster: boolean;

  /**
   * The **`Window.outerHeight`** read-only property returns the height in pixels of the whole browser window, including any sidebar, window chrome, and window-resizing borders/handles.
   */
  outerHeight: number;

  /**
   * **`Window.outerWidth`** read-only property returns the width of the outside of the browser window. It represents the width of the whole browser window including sidebar (if expanded), window chrome and window resizing borders/handles.
   */
  outerWidth: number;

  /**
   * The read-only `scrollX` property of the `Window` interface returns the number of pixels by which the document is currently scrolled horizontally. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number. You can get the number of pixels the document is scrolled vertically from the `scrollY` property.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/scrollX)
   */
  pageXOffset: number;

  /**
   * The read-only `scrollY` property of the `Window` interface returns the number of pixels by which the document is currently scrolled vertically. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number. You can get the number of pixels the document is scrolled horizontally from the `scrollX` property.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/scrollY)
   */
  pageYOffset: number;

  /**
   * The **`Window.parent`** property is a reference to the parent of the current window or subframe.
   */
  parent: WindowProxy;

  /**
   * Returns the **`personalbar`** object.
   */
  personalbar: BarProp;

  /**
   * The Window property **`screen`** returns a reference to the screen object associated with the window. The screen object, implementing the Screen interface, is a special object for inspecting properties of the screen on which the current window is being rendered.
   */
  screen: Screen;

  /**
   * The **`Window.screenLeft`** read-only property returns the horizontal distance, in CSS pixels, from the left border of the user's browser viewport to the left side of the screen.
   */
  screenLeft: number;

  /**
   * The **`Window.screenTop`** read-only property returns the vertical distance, in CSS pixels, from the top border of the user's browser viewport to the top side of the screen.
   */
  screenTop: number;

  /**
   * The **`Window.screenX`** read-only property returns the horizontal distance, in CSS pixels, of the left border of the user's browser viewport to the left side of the screen.
   */
  screenX: number;

  /**
   * The **`Window.screenY`** read-only property returns the vertical distance, in CSS pixels, of the top border of the user's browser viewport to the top edge of the screen.
   */
  screenY: number;

  /**
   * The read-only **`scrollX`** property of the Window interface returns the number of pixels by which the document is currently scrolled horizontally. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number. You can get the number of pixels the document is scrolled vertically from the scrollY property.
   */
  scrollX: number;

  /**
   * The read-only **`scrollY`** property of the Window interface returns the number of pixels by which the document is currently scrolled vertically. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number. You can get the number of pixels the document is scrolled horizontally from the scrollX property.
   */
  scrollY: number;

  /**
   * Returns the **`scrollbars`** object.
   */
  scrollbars: BarProp;

  /**
   * The **`Window.self`** read-only property returns the window itself, as a WindowProxy. It can be used with dot notation on a window object (that is, window.self) or standalone (self). The advantage of the standalone notation is that a similar notation exists for non-window contexts, such as in Web Workers. By using self, you can refer to the global scope in a way that will work not only in a window context (self will resolve to window.self) but also in a worker context (self will then resolve to WorkerGlobalScope.self).
   */
  self: Window & typeof globalThis;

  /**
   * The **`speechSynthesis`** read-only property of the Window object returns a SpeechSynthesis object, which is the entry point into using Web Speech API speech synthesis functionality.
   */
  speechSynthesis: SpeechSynthesis;

  /**
   * The **`status`** property of the Window interface was originally intended to set the text in the status bar at the bottom of the browser window. However, the HTML standard now requires setting window.status to have no effect on the text displayed in the status bar.
   */
  status: string;

  /**
   * Returns the **`statusbar`** object.
   */
  statusbar: BarProp;

  /**
   * Returns the **`toolbar`** object.
   */
  toolbar: BarProp;

  /**
   * Returns a reference to the **`top`**most window in the window hierarchy.
   */
  top: WindowProxy | null;

  /**
   * The **`visualViewport`** read-only property of the Window interface returns a VisualViewport object representing the visual viewport for a given window, or null if current document is not fully active.
   */
  visualViewport: VisualViewport | null;

  /**
   * The **`window`** property of a Window object points to the window object itself.
   */
  window: Window & typeof globalThis;

  /**
   * **`window.alert()`** instructs the browser to display a dialog with an optional message, and to wait until the user dismisses the dialog.
   */
  alert(message?: any): void;

  /**
   * The **`Window.blur()`** method does nothing.
   */
  blur(): void;

  /**
   * The **`window.cancelIdleCallback()`** method cancels a callback previously scheduled with window.requestIdleCallback().
   */
  cancelIdleCallback(handle: number): void;

  /**
   * The **`Window.captureEvents()`** method does nothing. Its original behavior has been removed from the specification, but the method itself has been retained so as not to break code that calls it.
   */
  captureEvents(): void;

  /**
   * The **`Window.close()`** method closes the current window, or the window on which it was called.
   */
  close(): void;

  /**
   * **`window.confirm()`** instructs the browser to display a dialog with an optional message, and to wait until the user either confirms or cancels the dialog.
   */
  confirm(message?: string): boolean;

  /**
   * Makes a request to bring the window to the front. It may fail due to user settings and the window isn't guaranteed to be frontmost before this method returns.
   */
  focus(): void;

  /**
   * The **`Window.getComputedStyle()`** method returns a live read-only CSSStyleProperties object containing the resolved values of all CSS properties of an element, after applying active stylesheets and resolving any computation those values may contain.
   */
  getComputedStyle(elt: Element, pseudoElt?: string | null): CSSStyleDeclaration;

  /**
   * The **`getSelection()`** method of the Window interface returns the Selection object associated with the window's document, representing the range of text selected by the user or the current position of the caret.
   */
  getSelection(): Selection | null;

  /**
   * The Window interface's **`matchMedia()`** method returns a new MediaQueryList object that can then be used to determine if the document matches the media query string, as well as to monitor the document to detect when it matches (or stops matching) that media query.
   */
  matchMedia(query: string): MediaQueryList;

  /**
   * The **`moveBy()`** method of the Window interface moves the current window by a specified amount.
   */
  moveBy(x: number, y: number): void;

  /**
   * The **`moveTo()`** method of the Window interface moves the current window to the specified coordinates.
   */
  moveTo(x: number, y: number): void;

  /**
   * The **`open()`** method of the Window interface loads a specified resource into a new or existing browsing context (that is, a tab, a window, or an iframe) under a specified name.
   */
  open(url?: string | URL, target?: string, features?: string): WindowProxy | null;

  /**
   * The **`window.postMessage()`** method safely enables cross-origin communication between Window objects; e.g., between a page and a pop-up that it spawned, or between a page and an iframe embedded within it.
   */
  postMessage(message: any, targetOrigin: string, transfer?: Transferable[]): void;

  /**
   * The `window.postMessage()` method safely enables cross-origin communication between `Window` objects; _e.g.,_ between a page and a pop-up that it spawned, or between a page and an iframe embedded within it.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Window/postMessage)
   */
  postMessage(message: any, options?: WindowPostMessageOptions): void;

  /**
   * Opens the **`print`** dialog to print the current document.
   */
  print(): void;

  /**
   * **`window.prompt()`** instructs the browser to display a dialog with an optional message prompting the user to input some text, and to wait until the user either submits the text or cancels the dialog.
   */
  prompt(message?: string, _default?: string): string | null;

  /**
   * Releases the window from trapping events of a specific type.
   */
  releaseEvents(): void;

  /**
   * The **`window.requestIdleCallback()`** method queues a function to be called during a browser's idle periods. This enables developers to perform background and low priority work on the main thread, without impacting latency-critical events such as animation and input response. Functions are generally called in first-in-first-out order; however, callbacks which have a timeout specified may be called out-of-order if necessary in order to run them before the timeout elapses.
   */
  requestIdleCallback(callback: IdleRequestCallback, options?: IdleRequestOptions): number;

  /**
   * The **`Window.resizeBy()`** method resizes the current window by a specified amount.
   */
  resizeBy(x: number, y: number): void;

  /**
   * The **`Window.resizeTo()`** method dynamically resizes the window.
   */
  resizeTo(width: number, height: number): void;

  /**
   * The **`Window.scroll()`** method scrolls the window to a particular place in the document.
   */
  scroll(options?: ScrollToOptions): void;

  /**
   * The `scroll()` method of the `Window` interface scrolls the window to a particular place in the document.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Window/scroll)
   */
  scroll(x: number, y: number): void;

  /**
   * The **`Window.scrollBy()`** method scrolls the document in the window by the given amount.
   */
  scrollBy(options?: ScrollToOptions): void;

  /**
   * The `scrollBy()` method of the `Window` interface scrolls the document in the window by the given amount.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Window/scrollBy)
   */
  scrollBy(x: number, y: number): void;

  /**
   * **`Window.scrollTo()`** scrolls to a particular set of coordinates in the document.
   */
  scrollTo(options?: ScrollToOptions): void;

  /**
   * The `scrollTo()` method of the `Window` interface scrolls to a particular set of coordinates in the document.
   *
   * [MDN Reference](https://developer.mozilla.org/en-US/docs/Web/API/Window/scrollTo)
   */
  scrollTo(x: number, y: number): void;

  /**
   * The **`window.stop()`** stops further resource loading in the current browsing context, equivalent to the stop button in the browser.
   */
  stop(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: Window, ev: WindowEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: Window, ev: WindowEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `Window`. Use it to inspect the instance API.
   */
  static prototype: Window;
};
