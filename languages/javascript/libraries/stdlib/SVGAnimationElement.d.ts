/**
 * The **`SVGAnimationElement`** interface is the base interface for all of the animation element interfaces: SVGAnimateElement, SVGSetElement, SVGAnimateColorElement, SVGAnimateMotionElement and SVGAnimateTransformElement.
 */
declare class SVGAnimationElement extends SVGElement,SVGTests {

  /**
   * The **`targetElement`** read-only property of the SVGAnimationElement interface refers to the element which is being animated. If no target element is being animated (for example, because the href attribute specifies an unknown element), the value returned is null.
   */
  targetElement: SVGElement | null;

  /**
   * The SVGAnimationElement method **`beginElement()`** creates a begin instance time for the current time. The new instance time is added to the begin instance times list. The behavior of this method is equivalent to beginElementAt(0).
   */
  beginElement(): void;

  /**
   * The SVGAnimationElement method **`beginElementAt()`** creates a begin instance time for the current time plus the specified offset. The new instance time is added to the begin instance times list.
   */
  beginElementAt(offset: number): void;

  /**
   * The SVGAnimationElement method **`endElement()`** creates an end instance time for the current time. The new instance time is added to the end instance times list. The behavior of this method is equivalent to endElementAt(0).
   */
  endElement(): void;

  /**
   * The SVGAnimationElement method **`endElementAt()`** creates an end instance time for the current time plus the specified offset. The new instance time is added to the end instance times list.
   */
  endElementAt(offset: number): void;

  /**
   * The SVGAnimationElement method **`getCurrentTime()`** returns a float representing the current time in seconds relative to time zero for the given time container.
   */
  getCurrentTime(): number;

  /**
   * The SVGAnimationElement method **`getSimpleDuration()`** returns a float representing the number of seconds for the simple duration for this animation.
   */
  getSimpleDuration(): number;

  /**
   * The SVGAnimationElement method **`getStartTime()`** returns a float representing the start time, in seconds, for this animation element's current interval, if it exists, regardless of whether the interval has begun yet.
   */
  getStartTime(): number;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: SVGAnimationElement, ev: SVGElementEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: SVGAnimationElement, ev: SVGElementEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `SVGAnimationElement`. Use it to inspect the instance API.
   */
  static prototype: SVGAnimationElement;

  /**
   * Construct an instance with `new SVGAnimationElement()`.
   *
   * The **`SVGAnimationElement`** interface is the base interface for all of the animation element interfaces: SVGAnimateElement, SVGSetElement, SVGAnimateColorElement, SVGAnimateMotionElement and SVGAnimateTransformElement.
   */
  constructor();
}
