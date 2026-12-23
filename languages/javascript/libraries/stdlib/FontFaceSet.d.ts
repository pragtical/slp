/**
 * The **`FontFaceSet`** interface of the CSS Font Loading API manages the loading of font-faces and querying of their download status.
 */
declare class FontFaceSet extends Set {

  /**
   * Assign a callback for the `loading` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/FontFaceSet/loading_event)
   */
  onloading: ((this: FontFaceSet, ev: FontFaceSetLoadEvent) => any) | null;

  /**
   * Assign a callback for the `loadingdone` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/FontFaceSet/loadingdone_event)
   */
  onloadingdone: ((this: FontFaceSet, ev: FontFaceSetLoadEvent) => any) | null;

  /**
   * Assign a callback for the `loadingerror` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/FontFaceSet/loadingerror_event)
   */
  onloadingerror: ((this: FontFaceSet, ev: FontFaceSetLoadEvent) => any) | null;

  /**
   * The **`ready`** read-only property of the FontFaceSet interface returns a Promise that resolves to the given FontFaceSet.
   */
  ready: Promise<FontFaceSet>;

  /**
   * The **`status`** read-only property of the FontFaceSet interface returns the loading state of the fonts in the set.
   */
  status: FontFaceSetLoadStatus;

  /**
   * The **`check()`** method of the FontFaceSet returns true if you can render some text using the given font specification without attempting to use any fonts in this FontFaceSet that are not yet fully loaded. This means you can use the font specification without causing a font swap.
   */
  check(font: string, text?: string): boolean;

  /**
   * The **`load()`** method of the FontFaceSet forces all the fonts given in parameters to be loaded.
   */
  load(font: string, text?: string): Promise<FontFace[]>;

  /**
   * Call the supplied function for each entry in iteration order. The callback's return value is ignored.
   */
  forEach(callbackfn: (value: FontFace, key: FontFace, parent: FontFaceSet) => void, thisArg?: any): void;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: FontFaceSet, ev: FontFaceSetEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: FontFaceSet, ev: FontFaceSetEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `FontFaceSet`. Use it to inspect the instance API.
   */
  static prototype: FontFaceSet;

  /**
   * Construct an instance with `new FontFaceSet()`.
   *
   * The **`FontFaceSet`** interface of the CSS Font Loading API manages the loading of font-faces and querying of their download status.
   */
  constructor();
}
