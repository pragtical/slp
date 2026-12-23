/**
 * The **`SVGSVGElement`** interface provides access to the properties of <svg> elements, as well as methods to manipulate them. This interface contains also various miscellaneous commonly-used utility methods, such as matrix operations and the ability to control the time of redraw on visual rendering devices.
 */
declare class SVGSVGElement extends SVGGraphicsElement,SVGFitToViewBox,WindowEventHandlers {

  /**
   * The **`currentScale`** property of the SVGSVGElement interface reflects the current scale factor relative to the initial view to take into account user magnification and panning operations on the outermost <svg> element.
   */
  currentScale: number;

  /**
   * The **`currentTranslate`** read-only property of the SVGSVGElement interface reflects the translation factor that takes into account user "magnification" corresponding to an outermost <svg> element.
   */
  currentTranslate: DOMPointReadOnly;

  /**
   * The **`height`** read-only property of the SVGSVGElement interface describes the vertical size of element as an SVGAnimatedLength. It reflects the <svg> element's height attribute, which may not be the SVG's rendered height.
   */
  height: SVGAnimatedLength;

  /**
   * The **`width`** read-only property of the SVGSVGElement interface describes the horizontal size of element as an SVGAnimatedLength. It reflects the <svg> element's width attribute, which may not be the SVG's rendered width.
   */
  width: SVGAnimatedLength;

  /**
   * The **`x`** read-only property of the SVGSVGElement interface describes the horizontal coordinate of the position of that SVG as an SVGAnimatedLength. When an <svg> is nested within another <svg>, the horizontal coordinate is a length in the user coordinate system that is the given distance from the origin of the user coordinate system along the x-axis. Its syntax is the same as that for <length>.
   */
  x: SVGAnimatedLength;

  /**
   * The **`y`** read-only property of the SVGSVGElement interface describes the vertical coordinate of the position of that SVG as an SVGAnimatedLength. When an <svg> is nested within another <svg>, the vertical coordinate is a length in the user coordinate system that is the given distance from the origin of the user coordinate system along the y-axis. Its syntax is the same as that for <length>.
   */
  y: SVGAnimatedLength;

  /**
   * The **`animationsPaused()`** method of the SVGSVGElement interface checks whether the animations in the SVG document fragment are currently paused.
   */
  animationsPaused(): boolean;

  /**
   * The **`checkEnclosure()`** method of the SVGSVGElement interface checks if the rendered content of the given element is entirely contained within the supplied rectangle.
   */
  checkEnclosure(element: SVGElement, rect: DOMRectReadOnly): boolean;

  /**
   * The **`checkIntersection()`** method of the SVGSVGElement interface checks if the rendered content of the given element intersects the supplied rectangle.
   */
  checkIntersection(element: SVGElement, rect: DOMRectReadOnly): boolean;

  /**
   * The **`createSVGAngle()`** method of the SVGSVGElement interface creates an SVGAngle object outside of any document trees.
   */
  createSVGAngle(): SVGAngle;

  /**
   * The **`createSVGLength()`** method of the SVGSVGElement interface creates an SVGLength object outside of any document trees.
   */
  createSVGLength(): SVGLength;

  /**
   * The **`createSVGMatrix()`** method of the SVGSVGElement interface creates a DOMMatrix object outside of any document trees.
   */
  createSVGMatrix(): DOMMatrix;

  /**
   * The **`createSVGNumber()`** method of the SVGSVGElement interface creates an SVGNumber object outside of any document trees.
   */
  createSVGNumber(): SVGNumber;

  /**
   * The **`createSVGPoint()`** method of the SVGSVGElement interface creates a DOMPoint object outside of any document trees.
   */
  createSVGPoint(): DOMPoint;

  /**
   * The **`createSVGRect()`** method of the SVGSVGElement interface creates a DOMRect object outside of any document trees.
   */
  createSVGRect(): DOMRect;

  /**
   * The **`createSVGTransform()`** method of the SVGSVGElement interface creates an SVGTransform object outside of any document trees.
   */
  createSVGTransform(): SVGTransform;

  /**
   * The **`createSVGTransformFromMatrix()`** method of the SVGSVGElement interface creates an SVGTransform object outside of any document trees, based on the given DOMMatrix object.
   */
  createSVGTransformFromMatrix(matrix?: DOMMatrix2DInit): SVGTransform;

  /**
   * The **`deselectAll()`** method of the SVGSVGElement interface unselects any selected objects, including any selections of text strings and type-in bars.
   */
  deselectAll(): void;

  /**
   * Force redraw on `SVGSVGElement`. Invoke on an existing instance.
   */
  forceRedraw(): void;

  /**
   * The **`getCurrentTime()`** method of the SVGSVGElement interface returns the current time in seconds relative to the start time for the current SVG document fragment.
   */
  getCurrentTime(): number;

  /**
   * The **`getElementById()`** method of the SVGSVGElement interface searches the SVG document fragment (i.e., the search is restricted to a subset of the document tree) for an Element whose id property matches the specified string.
   */
  getElementById(elementId: string): Element | null;

  /**
   * Get enclosure list on `SVGSVGElement`. Returns `NodeListOf<SVGCircleElement | SVGEllipseElement | SVGImageElement | SVGLineElement | SVGPathElement | SVGPolygonElement | SVGPolylineElement | SVGRectElement | SVGTextElement | SVGUseElement>`.
   */
  getEnclosureList(rect: DOMRectReadOnly, referenceElement: SVGElement | null): NodeListOf<SVGCircleElement | SVGEllipseElement | SVGImageElement | SVGLineElement | SVGPathElement | SVGPolygonElement | SVGPolylineElement | SVGRectElement | SVGTextElement | SVGUseElement>;

  /**
   * Get intersection list on `SVGSVGElement`. Returns `NodeListOf<SVGCircleElement | SVGEllipseElement | SVGImageElement | SVGLineElement | SVGPathElement | SVGPolygonElement | SVGPolylineElement | SVGRectElement | SVGTextElement | SVGUseElement>`.
   */
  getIntersectionList(rect: DOMRectReadOnly, referenceElement: SVGElement | null): NodeListOf<SVGCircleElement | SVGEllipseElement | SVGImageElement | SVGLineElement | SVGPathElement | SVGPolygonElement | SVGPolylineElement | SVGRectElement | SVGTextElement | SVGUseElement>;

  /**
   * The **`pauseAnimations()`** method of the SVGSVGElement interface suspends (i.e., pauses) all currently running animations that are defined within the SVG document fragment corresponding to this <svg> element, causing the animation clock corresponding to this document fragment to stand still until it is unpaused.
   */
  pauseAnimations(): void;

  /**
   * The **`setCurrentTime()`** method of the SVGSVGElement interface adjusts the clock for this SVG document fragment, establishing a new current time.
   */
  setCurrentTime(seconds: number): void;

  /**
   * Suspend redraw on `SVGSVGElement`. Returns `number`.
   */
  suspendRedraw(maxWaitMilliseconds: number): number;

  /**
   * The **`unpauseAnimations()`** method of the SVGSVGElement interface resumes (i.e., unpauses) currently running animations that are defined within the SVG document fragment, causing the animation clock to continue from the time at which it was suspended.
   */
  unpauseAnimations(): void;

  /**
   * Unsuspend redraw on `SVGSVGElement`. Invoke on an existing instance.
   */
  unsuspendRedraw(suspendHandleID: number): void;

  /**
   * Unsuspend redraw all on `SVGSVGElement`. Invoke on an existing instance.
   */
  unsuspendRedrawAll(): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGSVGElement, ev: SVGSVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGSVGElement, ev: SVGSVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGSVGElement`. Use it to inspect the instance API.
   */
  static prototype: SVGSVGElement;

  /**
   * Construct an instance with `new SVGSVGElement()`.
   *
   * The **`SVGSVGElement`** interface provides access to the properties of <svg> elements, as well as methods to manipulate them. This interface contains also various miscellaneous commonly-used utility methods, such as matrix operations and the ability to control the time of redraw on visual rendering devices.
   */
  constructor();
}
