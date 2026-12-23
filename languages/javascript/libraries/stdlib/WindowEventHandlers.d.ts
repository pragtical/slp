/**
 * Window event handlers interface. Members include `onafterprint`, `onbeforeprint`, `onbeforeunload` and `ongamepadconnected`.
 */
declare class WindowEventHandlers {

  /**
   * Assign a callback for the `afterprint` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/afterprint_event)
   */
  onafterprint: ((this: WindowEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `beforeprint` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/beforeprint_event)
   */
  onbeforeprint: ((this: WindowEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `beforeunload` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/beforeunload_event)
   */
  onbeforeunload: ((this: WindowEventHandlers, ev: BeforeUnloadEvent) => any) | null;

  /**
   * Assign a callback for the `gamepadconnected` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/gamepadconnected_event)
   */
  ongamepadconnected: ((this: WindowEventHandlers, ev: GamepadEvent) => any) | null;

  /**
   * Assign a callback for the `gamepaddisconnected` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/gamepaddisconnected_event)
   */
  ongamepaddisconnected: ((this: WindowEventHandlers, ev: GamepadEvent) => any) | null;

  /**
   * Assign a callback for the `hashchange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/hashchange_event)
   */
  onhashchange: ((this: WindowEventHandlers, ev: HashChangeEvent) => any) | null;

  /**
   * Assign a callback for the `languagechange` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/languagechange_event)
   */
  onlanguagechange: ((this: WindowEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `message` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/message_event)
   */
  onmessage: ((this: WindowEventHandlers, ev: MessageEvent) => any) | null;

  /**
   * Assign a callback for the `messageerror` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/messageerror_event)
   */
  onmessageerror: ((this: WindowEventHandlers, ev: MessageEvent) => any) | null;

  /**
   * Assign a callback for the `offline` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/offline_event)
   */
  onoffline: ((this: WindowEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `online` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/online_event)
   */
  ononline: ((this: WindowEventHandlers, ev: Event) => any) | null;

  /**
   * Assign a callback for the `pagehide` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/pagehide_event)
   */
  onpagehide: ((this: WindowEventHandlers, ev: PageTransitionEvent) => any) | null;

  /**
   * Assign a callback for the `pagereveal` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/pagereveal_event)
   */
  onpagereveal: ((this: WindowEventHandlers, ev: PageRevealEvent) => any) | null;

  /**
   * Assign a callback for the `pageshow` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/pageshow_event)
   */
  onpageshow: ((this: WindowEventHandlers, ev: PageTransitionEvent) => any) | null;

  /**
   * Assign a callback for the `pageswap` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/pageswap_event)
   */
  onpageswap: ((this: WindowEventHandlers, ev: PageSwapEvent) => any) | null;

  /**
   * Assign a callback for the `popstate` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/popstate_event)
   */
  onpopstate: ((this: WindowEventHandlers, ev: PopStateEvent) => any) | null;

  /**
   * Assign a callback for the `rejectionhandled` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/rejectionhandled_event)
   */
  onrejectionhandled: ((this: WindowEventHandlers, ev: PromiseRejectionEvent) => any) | null;

  /**
   * Assign a callback for the `storage` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/storage_event)
   */
  onstorage: ((this: WindowEventHandlers, ev: StorageEvent) => any) | null;

  /**
   * Assign a callback for the `unhandledrejection` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/Window/unhandledrejection_event)
   */
  onunhandledrejection: ((this: WindowEventHandlers, ev: PromiseRejectionEvent) => any) | null;

  /**
   * Assign a callback for the `unload` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   */
  onunload: ((this: WindowEventHandlers, ev: Event) => any) | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: WindowEventHandlers, ev: WindowEventHandlersEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: WindowEventHandlers, ev: WindowEventHandlersEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;
}
