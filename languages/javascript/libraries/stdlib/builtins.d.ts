/**
 * **`window.alert()`** instructs the browser to display a dialog with an optional message, and to wait until the user dismisses the dialog.
 */
declare function alert(message?: any): void;

/**
 * The **`Window.blur()`** method does nothing.
 */
declare function blur(): void;

/**
 * The **`window.cancelIdleCallback()`** method cancels a callback previously scheduled with window.requestIdleCallback().
 */
declare function cancelIdleCallback(handle: number): void;

/**
 * The **`Window.captureEvents()`** method does nothing. Its original behavior has been removed from the specification, but the method itself has been retained so as not to break code that calls it.
 */
declare function captureEvents(): void;

/**
 * The **`Window.close()`** method closes the current window, or the window on which it was called.
 */
declare function close(): void;

/**
 * **`window.confirm()`** instructs the browser to display a dialog with an optional message, and to wait until the user either confirms or cancels the dialog.
 */
declare function confirm(message?: string): boolean;

/**
 * Makes a request to bring the window to the front. It may fail due to user settings and the window isn't guaranteed to be frontmost before this method returns.
 */
declare function focus(): void;

/**
 * The **`Window.getComputedStyle()`** method returns a live read-only CSSStyleProperties object containing the resolved values of all CSS properties of an element, after applying active stylesheets and resolving any computation those values may contain.
 */
declare function getComputedStyle(elt: Element, pseudoElt?: string | null): CSSStyleDeclaration;

/**
 * The **`getSelection()`** method of the Window interface returns the Selection object associated with the window's document, representing the range of text selected by the user or the current position of the caret.
 */
declare function getSelection(): Selection | null;

/**
 * The Window interface's **`matchMedia()`** method returns a new MediaQueryList object that can then be used to determine if the document matches the media query string, as well as to monitor the document to detect when it matches (or stops matching) that media query.
 */
declare function matchMedia(query: string): MediaQueryList;

/**
 * The **`moveBy()`** method of the Window interface moves the current window by a specified amount.
 */
declare function moveBy(x: number, y: number): void;

/**
 * The **`moveTo()`** method of the Window interface moves the current window to the specified coordinates.
 */
declare function moveTo(x: number, y: number): void;

/**
 * The **`open()`** method of the Window interface loads a specified resource into a new or existing browsing context (that is, a tab, a window, or an iframe) under a specified name.
 */
declare function open(url?: string | URL, target?: string, features?: string): WindowProxy | null;

/**
 * Send a structured message to a window. Specify the expected target origin when transmitting data across origins.
 */
declare function postMessage(message: any, targetOrigin: string, transfer?: Transferable[]): void;

/**
 * Send a structured message to a window. Specify the expected target origin when transmitting data across origins.
 */
declare function postMessage(message: any, options?: WindowPostMessageOptions): void;

/**
 * Opens the **`print`** dialog to print the current document.
 */
declare function print(): void;

/**
 * **`window.prompt()`** instructs the browser to display a dialog with an optional message prompting the user to input some text, and to wait until the user either submits the text or cancels the dialog.
 */
declare function prompt(message?: string, _default?: string): string | null;

/**
 * Releases the window from trapping events of a specific type.
 */
declare function releaseEvents(): void;

/**
 * The **`window.requestIdleCallback()`** method queues a function to be called during a browser's idle periods. This enables developers to perform background and low priority work on the main thread, without impacting latency-critical events such as animation and input response. Functions are generally called in first-in-first-out order; however, callbacks which have a timeout specified may be called out-of-order if necessary in order to run them before the timeout elapses.
 */
declare function requestIdleCallback(callback: IdleRequestCallback, options?: IdleRequestOptions): number;

/**
 * The **`Window.resizeBy()`** method resizes the current window by a specified amount.
 */
declare function resizeBy(x: number, y: number): void;

/**
 * The **`Window.resizeTo()`** method dynamically resizes the window.
 */
declare function resizeTo(width: number, height: number): void;

/**
 * Move the document viewport to the given horizontal and vertical offsets in CSS pixels.
 */
declare function scroll(options?: ScrollToOptions): void;

/**
 * Move the document viewport to the given horizontal and vertical offsets in CSS pixels.
 */
declare function scroll(x: number, y: number): void;

/**
 * Shift the viewport relative to its current position. Positive offsets move right and down.
 */
declare function scrollBy(options?: ScrollToOptions): void;

/**
 * Shift the viewport relative to its current position. Positive offsets move right and down.
 */
declare function scrollBy(x: number, y: number): void;

/**
 * Move to absolute document coordinates. Pass an options object to request smooth scrolling.
 */
declare function scrollTo(options?: ScrollToOptions): void;

/**
 * Move to absolute document coordinates. Pass an options object to request smooth scrolling.
 */
declare function scrollTo(x: number, y: number): void;

/**
 * The **`window.stop()`** stops further resource loading in the current browsing context, equivalent to the stop button in the browser.
 */
declare function stop(): void;

/**
 * Return the window's string representation. Use location.href for the current URL.
 */
declare function toString(): string;

/**
 * The **`dispatchEvent()`** method of the EventTarget sends an Event to the object, (synchronously) invoking the affected event listeners in the appropriate order. The normal event processing rules (including the capturing and optional bubbling phase) also apply to events dispatched manually with dispatchEvent().
 */
declare function dispatchEvent(event: Event): boolean;

/**
 * Cancel a pending frame callback using the handle returned by requestAnimationFrame.
 */
declare function cancelAnimationFrame(handle: number): void;

/**
 * Run a callback before the next repaint. The timestamp is in milliseconds. Request another frame inside the callback to animate continuously.
 */
declare function requestAnimationFrame(callback: FrameRequestCallback): number;

/**
 * Decode Base64 to a binary string. Each code unit represents one byte. Invalid input throws an exception.
 */
declare function atob(data: string): string;

/**
 * Encode a binary string as Base64. Convert Unicode text to bytes first because each input character must fit in a byte.
 */
declare function btoa(data: string): string;

/**
 * Stop future calls for the interval identifier returned by `setInterval`.
 */
declare function clearInterval(id: number | undefined): void;

/**
 * Cancel a pending one-shot timer using the identifier returned by `setTimeout`.
 */
declare function clearTimeout(id: number | undefined): void;

/**
 * Asynchronously decode an image source into a bitmap. Call close() on the bitmap when its resources are no longer needed.
 */
declare function createImageBitmap(image: ImageBitmapSource, options?: ImageBitmapOptions): Promise<ImageBitmap>;

/**
 * Crop the source rectangle at (sx, sy) with size (sw, sh) before creating the bitmap. Await the resulting promise.
 */
declare function createImageBitmap(image: ImageBitmapSource, sx: number, sy: number, sw: number, sh: number, options?: ImageBitmapOptions): Promise<ImageBitmap>;

/**
 * Request a resource asynchronously. After awaiting the response, check `response.ok` before reading the body. HTTP error responses still fulfill the promise.
 */
declare function fetch(input: RequestInfo | URL, init?: RequestInit): Promise<Response>;

/**
 * Run the callback after the current script finishes and before the next task. Avoid recursive scheduling that can delay rendering.
 */
declare function queueMicrotask(callback: VoidFunction): void;

/**
 * Report a caught error through the host's uncaught exception reporting mechanism.
 */
declare function reportError(e: any): void;

/**
 * Schedule repeated callbacks at a delay in milliseconds. Cancel the timer with `clearInterval` when the work ends.
 */
declare function setInterval(handler: TimerHandler, timeout?: number, ...arguments: any[]): number;

/**
 * Schedule one call after a delay in milliseconds. Save the returned identifier for `clearTimeout`.
 */
declare function setTimeout(handler: TimerHandler, timeout?: number, ...arguments: any[]): number;

/**
 * Deep-copy supported values, including cyclic graphs. Objects listed for transfer are detached from the original.
 */
declare function structuredClone(value: T, options?: StructuredSerializeOptions): T;

/**
 * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
 */
declare function addEventListener(type: K, listener: (this: Window, ev: WindowEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

/**
 * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
 */
declare function addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

/**
 * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
 */
declare function removeEventListener(type: K, listener: (this: Window, ev: WindowEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

/**
 * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
 */
declare function removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

/**
 * Evaluates JavaScript code and executes it.
 */
declare function eval(x: string): any;

/**
 * Parse the initial digits using the supplied radix. Pass `10` for decimal input and check for `NaN` if no digits match.
 */
declare function parseInt(string: string, radix?: number): number;

/**
 * Read a decimal prefix, ignoring leading whitespace. Check for `NaN` before using the result.
 */
declare function parseFloat(string: string): number;

/**
 * Returns a Boolean value that indicates whether a value is the reserved value NaN (not a number).
 */
declare function isNaN(number: number): boolean;

/**
 * Determines whether a supplied number is finite.
 */
declare function isFinite(number: number): boolean;

/**
 * Gets the unencoded version of an encoded Uniform Resource Identifier (URI).
 */
declare function decodeURI(encodedURI: string): string;

/**
 * Decode a percent-encoded URL component. Malformed escape sequences throw `URIError`.
 */
declare function decodeURIComponent(encodedURIComponent: string): string;

/**
 * Encodes a text string as a valid Uniform Resource Identifier (URI)
 */
declare function encodeURI(uri: string): string;

/**
 * Percent-encode a single URL component. Use this for a query value, preserving separators outside the component.
 */
declare function encodeURIComponent(uriComponent: string | number | boolean): string;

/**
 * Computes a new string in which certain characters have been replaced by a hexadecimal escape sequence.
 */
declare function escape(string: string): string;

/**
 * Computes a new string in which hexadecimal escape sequences are replaced with the character that it represents.
 */
declare function unescape(string: string): string;

/**
 * Read the global `SVGMatrix` as a `typeof DOMMatrix` value.
 */
declare var SVGMatrix: typeof DOMMatrix;

/**
 * Read the global `WebKitCSSMatrix` as a `typeof DOMMatrix` value.
 */
declare var WebKitCSSMatrix: typeof DOMMatrix;

/**
 * Read the global `SVGPoint` as a `typeof DOMPoint` value.
 */
declare var SVGPoint: typeof DOMPoint;

/**
 * Read the global `SVGRect` as a `typeof DOMRect` value.
 */
declare var SVGRect: typeof DOMRect;

/**
 * Read the global `webkitURL` as a `typeof URL` value.
 */
declare var webkitURL: typeof URL;

/**
 * Read the global `clientInformation` as a `Navigator` value.
 */
declare var clientInformation: Navigator;

/**
 * The **`Window.closed`** read-only property indicates whether the referenced window is closed or not.
 */
declare var closed: boolean;

/**
 * The **`cookieStore`** read-only property of the Window interface returns a reference to the CookieStore object for the current document context. This is an entry point for the Cookie Store API.
 */
declare var cookieStore: CookieStore;

/**
 * The **`customElements`** read-only property of the Window interface returns a reference to the CustomElementRegistry object, which can be used to register new custom elements and get information about previously registered custom elements.
 */
declare var customElements: CustomElementRegistry;

/**
 * The **`devicePixelRatio`** of Window interface returns the ratio of the resolution in physical pixels to the resolution in CSS pixels for the current display device.
 */
declare var devicePixelRatio: number;

/**
 * The read-only Window property **`event`** returns the Event which is currently being handled by the site's code. Outside the context of an event handler, the value is always undefined.
 */
declare var event: Event | undefined;

/**
 * The **`external`** property of the Window API returns an instance of the External interface, which was intended to contain functions related to adding external search providers to the browser. However, this is now deprecated, and the contained methods are now dummy functions that do nothing as per spec.
 */
declare var external: External;

/**
 * The **`Window.frameElement`** property returns the element (such as <iframe> or <object>) in which the window is embedded.
 */
declare var frameElement: Element | null;

/**
 * Returns the window itself, which is an array-like object, listing the direct sub-**`frames`** of the current window.
 */
declare var frames: WindowProxy;

/**
 * The **`Window.history`** read-only property returns a reference to the History object, which provides an interface for manipulating the browser session history (pages visited in the tab or frame that the current page is loaded in).
 */
declare var history: History;

/**
 * The read-only **`innerHeight`** property of the Window interface returns the interior height of the window in pixels, including the height of the horizontal scroll bar, if present.
 */
declare var innerHeight: number;

/**
 * The read-only Window property **`innerWidth`** returns the interior width of the window in pixels (that is, the width of the window's layout viewport). That includes the width of the vertical scroll bar, if one is present.
 */
declare var innerWidth: number;

/**
 * Returns the number of frames (either <frame> or <iframe> elements) in the window.
 */
declare var length: number;

/**
 * Returns the **`locationbar`** object.
 */
declare var locationbar: BarProp;

/**
 * Returns the **`menubar`** object.
 */
declare var menubar: BarProp;

/**
 * The **`Window.name`** property gets/sets the name of the window's browsing context.
 */
declare var name: void;

/**
 * The **`navigation`** read-only property of the Window interface returns the current window's associated Navigation object.
 */
declare var navigation: Navigation;

/**
 * Available only in secure contexts.
 */
declare var ondevicemotion: ((this: Window, ev: DeviceMotionEvent) => any) | null;

/**
 * Available only in secure contexts.
 */
declare var ondeviceorientation: ((this: Window, ev: DeviceOrientationEvent) => any) | null;

/**
 * Available only in secure contexts.
 */
declare var ondeviceorientationabsolute: ((this: Window, ev: DeviceOrientationEvent) => any) | null;

/**
 * Assign a handler for the `orientationchange` event on the window. Clear the handler with `null`.
 */
declare var onorientationchange: ((this: Window, ev: Event) => any) | null;

/**
 * The Window interface's **`opener`** property returns a reference to the window that opened the window, either with open(), or by navigating a link with a target attribute.
 */
declare var opener: any;

/**
 * Returns the **`orientation`** in degrees (in 90-degree increments) of the viewport relative to the device's natural orientation.
 */
declare var orientation: number;

/**
 * The **`originAgentCluster`** read-only property of the Window interface returns true if this window belongs to an origin-keyed agent cluster: this means that the operating system has provided dedicated resources (for example an operating system process) to this window's origin that are not shared with windows from other origins.
 */
declare var originAgentCluster: boolean;

/**
 * The **`Window.outerHeight`** read-only property returns the height in pixels of the whole browser window, including any sidebar, window chrome, and window-resizing borders/handles.
 */
declare var outerHeight: number;

/**
 * **`Window.outerWidth`** read-only property returns the width of the outside of the browser window. It represents the width of the whole browser window including sidebar (if expanded), window chrome and window resizing borders/handles.
 */
declare var outerWidth: number;

/**
 * The read-only `scrollX` property of the `Window` interface returns the number of pixels by which the document is currently scrolled horizontally. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number. You can get the number of pixels the document is scrolled vertically from the `scrollY` property.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/scrollX)
 */
declare var pageXOffset: number;

/**
 * The read-only `scrollY` property of the `Window` interface returns the number of pixels by which the document is currently scrolled vertically. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number. You can get the number of pixels the document is scrolled horizontally from the `scrollX` property.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/scrollY)
 */
declare var pageYOffset: number;

/**
 * The **`Window.parent`** property is a reference to the parent of the current window or subframe.
 */
declare var parent: WindowProxy;

/**
 * Returns the **`personalbar`** object.
 */
declare var personalbar: BarProp;

/**
 * The Window property **`screen`** returns a reference to the screen object associated with the window. The screen object, implementing the Screen interface, is a special object for inspecting properties of the screen on which the current window is being rendered.
 */
declare var screen: Screen;

/**
 * The **`Window.screenLeft`** read-only property returns the horizontal distance, in CSS pixels, from the left border of the user's browser viewport to the left side of the screen.
 */
declare var screenLeft: number;

/**
 * The **`Window.screenTop`** read-only property returns the vertical distance, in CSS pixels, from the top border of the user's browser viewport to the top side of the screen.
 */
declare var screenTop: number;

/**
 * The **`Window.screenX`** read-only property returns the horizontal distance, in CSS pixels, of the left border of the user's browser viewport to the left side of the screen.
 */
declare var screenX: number;

/**
 * The **`Window.screenY`** read-only property returns the vertical distance, in CSS pixels, of the top border of the user's browser viewport to the top edge of the screen.
 */
declare var screenY: number;

/**
 * The read-only **`scrollX`** property of the Window interface returns the number of pixels by which the document is currently scrolled horizontally. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number. You can get the number of pixels the document is scrolled vertically from the scrollY property.
 */
declare var scrollX: number;

/**
 * The read-only **`scrollY`** property of the Window interface returns the number of pixels by which the document is currently scrolled vertically. This value is subpixel precise in modern browsers, meaning that it isn't necessarily a whole number. You can get the number of pixels the document is scrolled horizontally from the scrollX property.
 */
declare var scrollY: number;

/**
 * Returns the **`scrollbars`** object.
 */
declare var scrollbars: BarProp;

/**
 * The **`Window.self`** read-only property returns the window itself, as a WindowProxy. It can be used with dot notation on a window object (that is, window.self) or standalone (self). The advantage of the standalone notation is that a similar notation exists for non-window contexts, such as in Web Workers. By using self, you can refer to the global scope in a way that will work not only in a window context (self will resolve to window.self) but also in a worker context (self will then resolve to WorkerGlobalScope.self).
 */
declare var self: Window & typeof globalThis;

/**
 * The **`speechSynthesis`** read-only property of the Window object returns a SpeechSynthesis object, which is the entry point into using Web Speech API speech synthesis functionality.
 */
declare var speechSynthesis: SpeechSynthesis;

/**
 * The **`status`** property of the Window interface was originally intended to set the text in the status bar at the bottom of the browser window. However, the HTML standard now requires setting window.status to have no effect on the text displayed in the status bar.
 */
declare var status: string;

/**
 * Returns the **`statusbar`** object.
 */
declare var statusbar: BarProp;

/**
 * Returns the **`toolbar`** object.
 */
declare var toolbar: BarProp;

/**
 * Returns a reference to the **`top`**most window in the window hierarchy.
 */
declare var top: WindowProxy | null;

/**
 * The **`visualViewport`** read-only property of the Window interface returns a VisualViewport object representing the visual viewport for a given window, or null if current document is not fully active.
 */
declare var visualViewport: VisualViewport | null;

/**
 * The `abort` event is fired when media resource loading is stopped before completion, but not as the result of an error. This is usually achieved by removing the `src` attribute or setting it to the empty string (`""`), then calling `load()`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/abort_event)
 */
declare var onabort: ((this: Window, ev: UIEvent) => any) | null;

/**
 * The `animationcancel` event is fired when a CSS Animation unexpectedly aborts. In other words, any time it stops running without sending an `animationend` event. This might happen when the `animation-name` is changed such that the animation is removed, or when the animating node is hidden using CSS. Therefore, either directly or because any of its containing nodes are hidden.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/animationcancel_event)
 */
declare var onanimationcancel: ((this: Window, ev: AnimationEvent) => any) | null;

/**
 * The `animationend` event is fired when a CSS Animation has completed. If the animation aborts before reaching completion, such as if the element is removed from the DOM or the animation is removed from the element, the `animationend` event is not fired.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/animationend_event)
 */
declare var onanimationend: ((this: Window, ev: AnimationEvent) => any) | null;

/**
 * The `animationiteration` event is fired when an iteration of a CSS Animation ends, and another one begins. This event does not occur at the same time as the `animationend` event, and therefore does not occur for animations with an `animation-iteration-count` of one.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/animationiteration_event)
 */
declare var onanimationiteration: ((this: Window, ev: AnimationEvent) => any) | null;

/**
 * The `animationstart` event is fired when a CSS Animation has started. If there is an `animation-delay`, this event will fire once the delay period has expired. A negative delay will cause the event to fire with an `elapsedTime` equal to the absolute value of the delay (and, correspondingly, the animation will begin playing at that time index into the sequence).
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/animationstart_event)
 */
declare var onanimationstart: ((this: Window, ev: AnimationEvent) => any) | null;

/**
 * The `auxclick` event is fired at an `Element` when a non-primary pointing device button (any mouse button other than the primary—usually leftmost—button) has been pressed and released both within the same element.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/auxclick_event)
 */
declare var onauxclick: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The DOM `beforeinput` event fires when the value of an `input` or `textarea` element is about to be modified. But in contrast to the `input` event, it does not fire on the `select` element. The event also applies to elements with `contenteditable` enabled, and to any element when `designMode` is turned on.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/beforeinput_event)
 */
declare var onbeforeinput: ((this: Window, ev: InputEvent) => any) | null;

/**
 * An element receives a `beforematch` event when it is in the _hidden until found_ state and the browser is about to reveal its content because the user has found the content through the "find in page" feature or through fragment navigation.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/beforematch_event)
 */
declare var onbeforematch: ((this: Window, ev: Event) => any) | null;

/**
 * Assign a handler for the `beforetoggle` event on the window. Clear the handler with `null`.
 */
declare var onbeforetoggle: ((this: Window, ev: ToggleEvent) => any) | null;

/**
 * The `blur` event fires when an element has lost focus. The event does not bubble, but the related `focusout` event that follows does bubble.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/blur_event)
 */
declare var onblur: ((this: Window, ev: FocusEvent) => any) | null;

/**
 * The `cancel` event fires on a `dialog` element when the user triggers a close request.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLDialogElement/cancel_event)
 */
declare var oncancel: ((this: Window, ev: Event) => any) | null;

/**
 * The `canplay` event is fired when the user agent can play the media, but estimates that not enough data has been loaded to play the media up to its end without having to stop for further buffering of content.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/canplay_event)
 */
declare var oncanplay: ((this: Window, ev: Event) => any) | null;

/**
 * The `canplaythrough` event is fired when the user agent can play the media, and estimates that enough data has been loaded to play the media up to its end without having to stop for further buffering of content.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/canplaythrough_event)
 */
declare var oncanplaythrough: ((this: Window, ev: Event) => any) | null;

/**
 * The `change` event is fired for `input`, `select`, and `textarea` elements when the user modifies the element's value. Unlike the `input` event, the `change` event is not necessarily fired for each alteration to an element's `value`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/change_event)
 */
declare var onchange: ((this: Window, ev: Event) => any) | null;

/**
 * An element receives a `click` event when any of the following occurs:
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/click_event)
 */
declare var onclick: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `close` event is fired on an `HTMLDialogElement` object when the `dialog` it represents has been closed.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLDialogElement/close_event)
 */
declare var onclose: ((this: Window, ev: Event) => any) | null;

/**
 * The `command` event of the `HTMLElement` interface fires on an element that is controlled via a `button` with valid `commandForElement` and `command` values, whenever the button is interacted with (e.g., it is clicked).
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/command_event)
 */
declare var oncommand: ((this: Window, ev: Event) => any) | null;

/**
 * The `contextlost` event of the Canvas API is fired if the user agent detects that the backing storage associated with a `CanvasRenderingContext2D` context is lost. Contexts can be lost for several reasons like driver crashes or the application runs out of memory, etc.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLCanvasElement/contextlost_event)
 */
declare var oncontextlost: ((this: Window, ev: Event) => any) | null;

/**
 * The `contextmenu` event fires when the user attempts to open a context menu. This event is typically triggered by clicking the right mouse button, or by pressing the context menu key.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/contextmenu_event)
 */
declare var oncontextmenu: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `contextrestored` event of the Canvas API is fired if the user agent restores the backing storage for a `CanvasRenderingContext2D`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLCanvasElement/contextrestored_event)
 */
declare var oncontextrestored: ((this: Window, ev: Event) => any) | null;

/**
 * The `copy` event of the Clipboard API fires when the user initiates a copy action through the browser's user interface.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/copy_event)
 */
declare var oncopy: ((this: Window, ev: ClipboardEvent) => any) | null;

/**
 * The `cuechange` event fires when a `TextTrack` has changed the currently displaying cues. The event is fired on both the `TextTrack` and the `HTMLTrackElement` in which it's being presented, if any.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLTrackElement/cuechange_event)
 */
declare var oncuechange: ((this: Window, ev: Event) => any) | null;

/**
 * The `cut` event of the Clipboard API is fired when the user has initiated a "cut" action through the browser's user interface.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/cut_event)
 */
declare var oncut: ((this: Window, ev: ClipboardEvent) => any) | null;

/**
 * The `dblclick` event fires when a pointing device button (such as a mouse's primary button) is double-clicked; that is, when it's rapidly clicked twice on a single element within a very short span of time.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/dblclick_event)
 */
declare var ondblclick: ((this: Window, ev: MouseEvent) => any) | null;

/**
 * The `drag` event is fired repeatedly as an element or text selection is being dragged by the user. The firing frequency depends on the browser, operating system, and pointer movement; do not rely on a fixed interval.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/drag_event)
 */
declare var ondrag: ((this: Window, ev: DragEvent) => any) | null;

/**
 * The `dragend` event is fired when a drag operation ends (by releasing a mouse button or hitting the escape key).
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragend_event)
 */
declare var ondragend: ((this: Window, ev: DragEvent) => any) | null;

/**
 * The `dragenter` event is fired when a dragged element or text selection enters a valid drop target. The target object is the _immediate user selection_ (the element directly indicated by the user as the drop target), or the `body` element.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragenter_event)
 */
declare var ondragenter: ((this: Window, ev: DragEvent) => any) | null;

/**
 * The `dragleave` event is fired when a dragged element or text selection leaves a valid drop target.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragleave_event)
 */
declare var ondragleave: ((this: Window, ev: DragEvent) => any) | null;

/**
 * The `dragover` event is fired repeatedly when an element or text selection is being dragged over a potential drop target.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragover_event)
 */
declare var ondragover: ((this: Window, ev: DragEvent) => any) | null;

/**
 * The `dragstart` event is fired when the user starts dragging an element or text selection.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/dragstart_event)
 */
declare var ondragstart: ((this: Window, ev: DragEvent) => any) | null;

/**
 * The `drop` event is fired when an element or text selection is dropped on a valid drop target. To ensure that the `drop` event always fires as expected, you should always include a `preventDefault()` call in the part of your code which handles the `dragover` event.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/drop_event)
 */
declare var ondrop: ((this: Window, ev: DragEvent) => any) | null;

/**
 * The `durationchange` event is fired when the `duration` attribute has been updated.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/durationchange_event)
 */
declare var ondurationchange: ((this: Window, ev: Event) => any) | null;

/**
 * The `emptied` event is fired when the media has become empty; for example, this event is sent if the media has already been loaded (or partially loaded), and the `load()` method is called to reload it.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/emptied_event)
 */
declare var onemptied: ((this: Window, ev: Event) => any) | null;

/**
 * The `ended` event is fired when playback or streaming has stopped because the end of the media was reached or because no further data is available.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/ended_event)
 */
declare var onended: ((this: Window, ev: Event) => any) | null;

/**
 * The `error` event is fired on an element when a resource failed to load, or can't be used. For example, if a script has an execution error or an image can't be found or is invalid.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/error_event)
 */
declare var onerror: OnErrorEventHandler;

/**
 * The `focus` event fires when an element has received focus. The event does not bubble, but the related `focusin` event that follows does bubble.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/focus_event)
 */
declare var onfocus: ((this: Window, ev: FocusEvent) => any) | null;

/**
 * The `formdata` event fires after the entry list representing the form's data is constructed. This happens when the form is submitted, but can also be triggered by the invocation of a `FormData()` constructor.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLFormElement/formdata_event)
 */
declare var onformdata: ((this: Window, ev: FormDataEvent) => any) | null;

/**
 * The `gotpointercapture` event is fired when an element captures a pointer using `setPointerCapture()`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/gotpointercapture_event)
 */
declare var ongotpointercapture: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `input` event fires when the `value` of an `input`, `select`, or `textarea` element has been changed as a direct result of a user action (such as typing in a textbox or checking a checkbox).
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/input_event)
 */
declare var oninput: ((this: Window, ev: InputEvent) => any) | null;

/**
 * The `invalid` event fires when a submittable element has been checked for validity and doesn't satisfy its constraints.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLInputElement/invalid_event)
 */
declare var oninvalid: ((this: Window, ev: Event) => any) | null;

/**
 * The `keydown` event is fired when a key is pressed.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/keydown_event)
 */
declare var onkeydown: ((this: Window, ev: KeyboardEvent) => any) | null;

/**
 * Assign a handler for the `keypress` event on the window. Clear the handler with `null`.
 */
declare var onkeypress: ((this: Window, ev: KeyboardEvent) => any) | null;

/**
 * The `keyup` event is fired when a key is released.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/keyup_event)
 */
declare var onkeyup: ((this: Window, ev: KeyboardEvent) => any) | null;

/**
 * The `load` event fires for elements containing a resource when the resource has successfully loaded. Currently, the list of supported HTML elements are: `embed`, `iframe`, `img`, `link`, `object`, `script`, `style`, and `track`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLElement/load_event)
 */
declare var onload: ((this: Window, ev: Event) => any) | null;

/**
 * The `loadeddata` event is fired when the frame at the current playback position of the media has finished loading; often the first frame.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/loadeddata_event)
 */
declare var onloadeddata: ((this: Window, ev: Event) => any) | null;

/**
 * The `loadedmetadata` event is fired when the metadata has been loaded.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/loadedmetadata_event)
 */
declare var onloadedmetadata: ((this: Window, ev: Event) => any) | null;

/**
 * The `loadstart` event is fired when the browser has started to load a resource.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/loadstart_event)
 */
declare var onloadstart: ((this: Window, ev: Event) => any) | null;

/**
 * The `lostpointercapture` event is fired when a captured pointer is released.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/lostpointercapture_event)
 */
declare var onlostpointercapture: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `mousedown` event is fired at an `Element` when a pointing device button is pressed while the pointer is inside the element.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mousedown_event)
 */
declare var onmousedown: ((this: Window, ev: MouseEvent) => any) | null;

/**
 * The `mouseenter` event is fired at an `Element` when a pointing device (usually a mouse) is initially moved so that its hotspot is within the element at which the event was fired.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseenter_event)
 */
declare var onmouseenter: ((this: Window, ev: MouseEvent) => any) | null;

/**
 * The `mouseleave` event is fired at an `Element` when the cursor of a pointing device (usually a mouse) is moved out of it.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseleave_event)
 */
declare var onmouseleave: ((this: Window, ev: MouseEvent) => any) | null;

/**
 * The `mousemove` event is fired at an element when a pointing device (usually a mouse) is moved while the cursor's hotspot is inside it.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mousemove_event)
 */
declare var onmousemove: ((this: Window, ev: MouseEvent) => any) | null;

/**
 * The `mouseout` event is fired at an `Element` when a pointing device (usually a mouse) is used to move the cursor so that it is no longer contained within the element or one of its children.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseout_event)
 */
declare var onmouseout: ((this: Window, ev: MouseEvent) => any) | null;

/**
 * The `mouseover` event is fired at an `Element` when a pointing device (such as a mouse or trackpad) is used to move the cursor onto the element or one of its child elements.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseover_event)
 */
declare var onmouseover: ((this: Window, ev: MouseEvent) => any) | null;

/**
 * The `mouseup` event is fired at an `Element` when a button on a pointing device (such as a mouse or trackpad) is released while the pointer is located inside it.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/mouseup_event)
 */
declare var onmouseup: ((this: Window, ev: MouseEvent) => any) | null;

/**
 * The `paste` event of the Clipboard API is fired when the user has initiated a "paste" action through the browser's user interface.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/paste_event)
 */
declare var onpaste: ((this: Window, ev: ClipboardEvent) => any) | null;

/**
 * The `pause` event is sent when a request to pause an activity is handled and the activity has entered its paused state, most commonly after the media has been paused through a call to the element's `pause()` method.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/pause_event)
 */
declare var onpause: ((this: Window, ev: Event) => any) | null;

/**
 * The `play` event is fired when the `paused` property is changed from `true` to `false`, as a result of the `play` method, or the `autoplay` attribute.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/play_event)
 */
declare var onplay: ((this: Window, ev: Event) => any) | null;

/**
 * The `playing` event is fired after playback is first started, and whenever it is restarted. For example it is fired when playback resumes after having been paused or delayed due to lack of data.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/playing_event)
 */
declare var onplaying: ((this: Window, ev: Event) => any) | null;

/**
 * The `pointercancel` event is fired when the browser determines that there are unlikely to be any more pointer events, or if after the `pointerdown` event is fired, the pointer is then used to manipulate the viewport by panning, zooming, or scrolling.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointercancel_event)
 */
declare var onpointercancel: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `pointerdown` event is fired when a pointer becomes active. For mouse, it is fired when the device transitions from no buttons pressed to at least one button pressed. For touch, it is fired when physical contact is made with the digitizer. For pen, it is fired when the stylus makes physical contact with the digitizer.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerdown_event)
 */
declare var onpointerdown: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `pointerenter` event fires when a pointing device is moved into the hit test boundaries of an element or one of its descendants, including as a result of a `pointerdown` event from a device that does not support hover (see `pointerdown`). Otherwise, `pointerenter` works the same as `mouseenter`, and are dispatched at the same time. They are also dispatched at the same time as `mouseover` and `pointerover` events, if appropriate.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerenter_event)
 */
declare var onpointerenter: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `pointerleave` event is fired when a pointing device is moved out of the hit test boundaries of an element. For pen devices, this event is fired when the stylus leaves the hover range detectable by the digitizer. Otherwise, `pointerleave` works the same as `mouseleave`, and are dispatched at the same time. They are also dispatched at the same time as `mouseout` and `pointerout` events, if appropriate.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerleave_event)
 */
declare var onpointerleave: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `pointermove` event is fired when a pointer changes coordinates, and the pointer has not been canceled by a browser touch-action. The event is also fired when a pointer changes any of its other properties, provided the change doesn't produce some other pointer event. This includes any change to pressure, tangential pressure, tilt, twist, contact geometry (width and height), or [chorded buttons](https://w3c.github.io/pointerevents/#dfn-chorded-buttons).
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointermove_event)
 */
declare var onpointermove: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `pointerout` event is fired for several reasons including: pointing device is moved out of the _hit test_ boundaries of an element; firing the `pointerup` event for a device that does not support hover (see `pointerup`); after firing the `pointercancel` event (see `pointercancel`); when a pen stylus leaves the hover range detectable by the digitizer.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerout_event)
 */
declare var onpointerout: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `pointerover` event is fired when a pointing device is moved into an element's hit test boundaries.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerover_event)
 */
declare var onpointerover: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * Available only in secure contexts.
 */
declare var onpointerrawupdate: ((this: Window, ev: Event) => any) | null;

/**
 * The `pointerup` event is fired when a pointer is no longer active. Remember that it is possible to get a `pointercancel` event instead.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/pointerup_event)
 */
declare var onpointerup: ((this: Window, ev: PointerEvent) => any) | null;

/**
 * The `progress` event is fired periodically as the browser loads a resource.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/progress_event)
 */
declare var onprogress: ((this: Window, ev: ProgressEvent) => any) | null;

/**
 * The `ratechange` event is fired when the playback rate has changed.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/ratechange_event)
 */
declare var onratechange: ((this: Window, ev: Event) => any) | null;

/**
 * The `reset` event fires when a `form` is reset.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLFormElement/reset_event)
 */
declare var onreset: ((this: Window, ev: Event) => any) | null;

/**
 * The `resize` event of the `HTMLVideoElement` interface fires when one or both of the `videoWidth` and `videoHeight` properties have just been updated.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLVideoElement/resize_event)
 */
declare var onresize: ((this: Window, ev: UIEvent) => any) | null;

/**
 * The `scroll` event fires when the document view has been scrolled. To detect when scrolling has completed, see the `scrollend` event of `Document`. For element scrolling, see `scroll` event of `Element`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/scroll_event)
 */
declare var onscroll: ((this: Window, ev: Event) => any) | null;

/**
 * The `scrollend` event fires when the document view has completed scrolling. Scrolling is considered completed when the scroll position has no more pending updates and the user has completed their gesture.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/scrollend_event)
 */
declare var onscrollend: ((this: Window, ev: Event) => any) | null;

/**
 * The `securitypolicyviolation` event is fired when a Content Security Policy is violated.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/securitypolicyviolation_event)
 */
declare var onsecuritypolicyviolation: ((this: Window, ev: SecurityPolicyViolationEvent) => any) | null;

/**
 * The `seeked` event is fired when a seek operation completed, the current playback position has changed, and the Boolean `seeking` attribute is changed to `false`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/seeked_event)
 */
declare var onseeked: ((this: Window, ev: Event) => any) | null;

/**
 * The `seeking` event is fired when a seek operation starts, meaning the Boolean `seeking` attribute has changed to `true` and the media is seeking a new position.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/seeking_event)
 */
declare var onseeking: ((this: Window, ev: Event) => any) | null;

/**
 * The `select` event of the `HTMLInputElement` interface fires when the selection's extent or direction is changed programmatically, or when the user selects text.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLInputElement/select_event)
 */
declare var onselect: ((this: Window, ev: Event) => any) | null;

/**
 * The browser fires the `selectionchange` event of the Selection API when the current `Selection` of a `Document` changes. A document selection represents either a range of selected content across DOM nodes or a collapsed caret position.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Document/selectionchange_event)
 */
declare var onselectionchange: ((this: Window, ev: Event) => any) | null;

/**
 * The `selectstart` event of the Selection API is fired when a user starts a new selection.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Node/selectstart_event)
 */
declare var onselectstart: ((this: Window, ev: Event) => any) | null;

/**
 * The `slotchange` event is fired on an `HTMLSlotElement` instance (`slot` element) when the node(s) contained in that slot change.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLSlotElement/slotchange_event)
 */
declare var onslotchange: ((this: Window, ev: Event) => any) | null;

/**
 * The `stalled` event is fired when the user agent is trying to fetch media data, but data is unexpectedly not forthcoming.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/stalled_event)
 */
declare var onstalled: ((this: Window, ev: Event) => any) | null;

/**
 * The `submit` event fires when a `form` is submitted.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLFormElement/submit_event)
 */
declare var onsubmit: ((this: Window, ev: SubmitEvent) => any) | null;

/**
 * The `suspend` event is fired when the user agent is intentionally not fetching media data, in which case `HTMLMediaElement.networkState` is set to `HTMLMediaElement.NETWORK_IDLE`. This can happen if there's no more data to load, or if loading is unnecessary; for example, the browser may decide to only buffer 5 minutes of a video in advance, in which case loading is suspended until the user watches more of the video.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/suspend_event)
 */
declare var onsuspend: ((this: Window, ev: Event) => any) | null;

/**
 * The `timeupdate` event is fired when the time indicated by the `currentTime` attribute has been updated.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/timeupdate_event)
 */
declare var ontimeupdate: ((this: Window, ev: Event) => any) | null;

/**
 * Assign a handler for the `toggle` event on the window. Clear the handler with `null`.
 */
declare var ontoggle: ((this: Window, ev: ToggleEvent) => any) | null;

/**
 * The `touchcancel` event is fired when one or more touch points have been disrupted in an implementation-specific manner.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/touchcancel_event)
 */
declare var ontouchcancel: ((this: Window, ev: TouchEvent) => any) | null | undefined;

/**
 * The `touchend` event fires when one or more touch points are removed from the touch surface. Remember that it is possible to get a `touchcancel` event instead.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/touchend_event)
 */
declare var ontouchend: ((this: Window, ev: TouchEvent) => any) | null | undefined;

/**
 * The `touchmove` event is fired when one or more touch points are moved along the touch surface.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/touchmove_event)
 */
declare var ontouchmove: ((this: Window, ev: TouchEvent) => any) | null | undefined;

/**
 * The `touchstart` event is fired when one or more touch points are placed on the touch surface.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/touchstart_event)
 */
declare var ontouchstart: ((this: Window, ev: TouchEvent) => any) | null | undefined;

/**
 * The `transitioncancel` event is fired when a CSS transition is canceled.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/transitioncancel_event)
 */
declare var ontransitioncancel: ((this: Window, ev: TransitionEvent) => any) | null;

/**
 * The `transitionend` event is fired when a CSS transition has completed. In the case where a transition is removed before completion, such as if the `transition-property` is removed or `display` is set to `none`, then the event will not be generated.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/transitionend_event)
 */
declare var ontransitionend: ((this: Window, ev: TransitionEvent) => any) | null;

/**
 * The `transitionrun` event is fired when a CSS transition is first created, i.e., before any `transition-delay` has begun.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/transitionrun_event)
 */
declare var ontransitionrun: ((this: Window, ev: TransitionEvent) => any) | null;

/**
 * The `transitionstart` event is fired when a CSS transition has actually started, i.e., after any `transition-delay` has ended.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/transitionstart_event)
 */
declare var ontransitionstart: ((this: Window, ev: TransitionEvent) => any) | null;

/**
 * The `volumechange` event is fired when either the `volume` attribute or the `muted` attribute has changed.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/volumechange_event)
 */
declare var onvolumechange: ((this: Window, ev: Event) => any) | null;

/**
 * The `waiting` event is fired when playback has stopped because of a temporary lack of data.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/HTMLMediaElement/waiting_event)
 */
declare var onwaiting: ((this: Window, ev: Event) => any) | null;

/**
 * Assign a handler for the `webkitanimationend` event on the window. Clear the handler with `null`.
 */
declare var onwebkitanimationend: ((this: Window, ev: Event) => any) | null;

/**
 * Assign a handler for the `webkitanimationiteration` event on the window. Clear the handler with `null`.
 */
declare var onwebkitanimationiteration: ((this: Window, ev: Event) => any) | null;

/**
 * Assign a handler for the `webkitanimationstart` event on the window. Clear the handler with `null`.
 */
declare var onwebkitanimationstart: ((this: Window, ev: Event) => any) | null;

/**
 * Assign a handler for the `webkittransitionend` event on the window. Clear the handler with `null`.
 */
declare var onwebkittransitionend: ((this: Window, ev: Event) => any) | null;

/**
 * The `wheel` event fires when the user rotates a wheel button on a pointing device (typically a mouse). It is also fired for related devices that simulate wheel actions, such as trackpads and mouse balls.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Element/wheel_event)
 */
declare var onwheel: ((this: Window, ev: WheelEvent) => any) | null;

/**
 * The `afterprint` event is fired after the associated document has started printing or the print preview has been closed.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/afterprint_event)
 */
declare var onafterprint: ((this: Window, ev: Event) => any) | null;

/**
 * The `beforeprint` event is fired when the associated document is about to be printed or previewed for printing.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/beforeprint_event)
 */
declare var onbeforeprint: ((this: Window, ev: Event) => any) | null;

/**
 * The `beforeunload` event is fired when the current window, contained document, and associated resources are about to be unloaded. The document is still visible and the event is still cancelable at this point.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/beforeunload_event)
 */
declare var onbeforeunload: ((this: Window, ev: BeforeUnloadEvent) => any) | null;

/**
 * The `gamepadconnected` event is fired when the browser detects that a gamepad has been connected or the first time a button/axis of the gamepad is used.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/gamepadconnected_event)
 */
declare var ongamepadconnected: ((this: Window, ev: GamepadEvent) => any) | null;

/**
 * The `gamepaddisconnected` event is fired when the browser detects that a gamepad has been disconnected.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/gamepaddisconnected_event)
 */
declare var ongamepaddisconnected: ((this: Window, ev: GamepadEvent) => any) | null;

/**
 * The `hashchange` event is fired when the fragment identifier of the URL has changed (the part of the URL beginning with and following the `#` symbol).
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/hashchange_event)
 */
declare var onhashchange: ((this: Window, ev: HashChangeEvent) => any) | null;

/**
 * The `languagechange` event is fired at the global scope object when the user's preferred language changes.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/languagechange_event)
 */
declare var onlanguagechange: ((this: Window, ev: Event) => any) | null;

/**
 * Assign a handler for the `message` event on the window. Clear the handler with `null`.
 */
declare var onmessage: ((this: Window, ev: MessageEvent) => any) | null;

/**
 * Assign a handler for the `messageerror` event on the window. Clear the handler with `null`.
 */
declare var onmessageerror: ((this: Window, ev: MessageEvent) => any) | null;

/**
 * The `offline` event of the `Window` interface is fired when the browser has lost access to the network and the value of `Navigator.onLine` switches to `false`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/offline_event)
 */
declare var onoffline: ((this: Window, ev: Event) => any) | null;

/**
 * The `online` event of the `Window` interface is fired when the browser has gained access to the network and the value of `Navigator.onLine` switches to `true`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/online_event)
 */
declare var ononline: ((this: Window, ev: Event) => any) | null;

/**
 * The `pagehide` event is sent to a `Window` when the browser hides the current page in the process of presenting a different page from the session's history.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/pagehide_event)
 */
declare var onpagehide: ((this: Window, ev: PageTransitionEvent) => any) | null;

/**
 * The `pagereveal` event is fired when a document is first rendered, either when loading a fresh document from the network or activating a document (either from back/forward cache (bfcache) or prerender).
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/pagereveal_event)
 */
declare var onpagereveal: ((this: Window, ev: PageRevealEvent) => any) | null;

/**
 * The `pageshow` event is sent to a `Window` when the browser navigates to a new document.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/pageshow_event)
 */
declare var onpageshow: ((this: Window, ev: PageTransitionEvent) => any) | null;

/**
 * The `pageswap` event is fired when you navigate across documents, when the previous document is about to unload.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/pageswap_event)
 */
declare var onpageswap: ((this: Window, ev: PageSwapEvent) => any) | null;

/**
 * The `popstate` event of the `Window` interface is fired when the active history entry changes while the user navigates the session history. It changes the current history entry to that of the last page the user visited or, if `history.pushState()` has been used to add a history entry to the history stack, that history entry is used instead.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/popstate_event)
 */
declare var onpopstate: ((this: Window, ev: PopStateEvent) => any) | null;

/**
 * The `rejectionhandled` event is sent to the script's global scope (usually `window` but also `Worker`) whenever a rejected JavaScript `Promise` is handled late, i.e., when a handler is attached to the promise after its rejection had caused an `unhandledrejection` event.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/rejectionhandled_event)
 */
declare var onrejectionhandled: ((this: Window, ev: PromiseRejectionEvent) => any) | null;

/**
 * The `storage` event of the `Window` interface fires when another document that shares the same storage area (either `localStorage` or `sessionStorage`) as the current window updates that storage area. The event is _not_ fired on the window that made the change.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/storage_event)
 */
declare var onstorage: ((this: Window, ev: StorageEvent) => any) | null;

/**
 * The `unhandledrejection` event is sent to the global scope of a script when a JavaScript `Promise` that has no rejection handler is rejected; typically, this is the `window`, but may also be a `Worker`.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/unhandledrejection_event)
 */
declare var onunhandledrejection: ((this: Window, ev: PromiseRejectionEvent) => any) | null;

/**
 * Assign a handler for the `unload` event on the window. Clear the handler with `null`.
 */
declare var onunload: ((this: Window, ev: Event) => any) | null;

/**
 * The `localStorage` read-only property of the `window` interface allows you to access a `Storage` object for the `Document`'s `origin`; the stored data is saved across browser sessions.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/localStorage)
 */
declare var localStorage: Storage;

/**
 * Available only in secure contexts.
 */
declare var caches: CacheStorage;

/**
 * The `crossOriginIsolated` read-only property of the `Window` interface returns a boolean value that indicates whether the document is cross-origin isolated.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/crossOriginIsolated)
 */
declare var crossOriginIsolated: boolean;

/**
 * The `crypto` read-only property of the `Window` interface returns the `Crypto` object for this window's scope. This object gives web pages access to certain cryptographic related services.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/crypto)
 */
declare var crypto: Crypto;

/**
 * The `indexedDB` read-only property of the `Window` interface provides a mechanism for applications to asynchronously access the capabilities of indexed databases.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/indexedDB)
 */
declare var indexedDB: IDBFactory;

/**
 * The `isSecureContext` read-only property of the `Window` interface returns a boolean indicating whether the current context is secure (`true`) or not (`false`).
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/isSecureContext)
 */
declare var isSecureContext: boolean;

/**
 * The `origin` read-only property of the `Window` interface returns the origin of the global scope, serialized as a string.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/origin)
 */
declare var origin: string;

/**
 * The `performance` read-only property of the `Window` interface returns a `Performance` object, which can be used to gather performance information about code running in the window's scope.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/performance)
 */
declare var performance: Performance;

/**
 * The `scheduler` read-only property of the `Window` interface is the entry point for using the Prioritized Task Scheduling API.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/scheduler)
 */
declare var scheduler: Scheduler;

/**
 * The read-only `sessionStorage` property accesses a session `Storage` object for the current `origin`. `sessionStorage` is similar to `localStorage`; the difference is that while `localStorage` is partitioned by origin only, `sessionStorage` is partitioned by both origin and browser tabs (top-level browsing contexts). The data in `sessionStorage` is only kept for the duration of the page session.
 *
 * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/sessionStorage)
 */
declare var sessionStorage: Storage;

/**
 * Read the global `NaN` as a `number` value.
 */
declare var NaN: number;

/**
 * Read the global `Infinity` as a `number` value.
 */
declare var Infinity: number;

/**
 * Browser constructor. Check for `NodeFilter` on `globalThis` before using it outside a window.
 */
declare var NodeFilter: NodeFilter;

/**
 * Browser constructor. Check for `Audio` on `globalThis` before using it outside a window.
 */
declare var Audio: HTMLAudioElement;

/**
 * Browser constructor. Check for `Image` on `globalThis` before using it outside a window.
 */
declare var Image: HTMLImageElement;

/**
 * Browser constructor. Check for `Option` on `globalThis` before using it outside a window.
 */
declare var Option: HTMLOptionElement;

/**
 * Access global bindings across hosts. For example, check `typeof globalThis.fetch` before using the Fetch API.
 */
declare var globalThis: typeof globalThis;

/**
 * A missing value, distinct from `null`. Test with `value === undefined` before using an optional argument.
 */
declare var undefined: undefined;
