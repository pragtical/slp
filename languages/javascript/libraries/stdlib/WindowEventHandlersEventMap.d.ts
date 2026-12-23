/**
 * Window event handlers event map interface. Pass to `WindowEventHandlers.addEventListener()` and `WindowEventHandlers.removeEventListener()`.
 */
declare class WindowEventHandlersEventMap {

  /**
   * The `afterprint` event supplies a `Event` to a listener registered for this name.
   */
  afterprint: Event;

  /**
   * The `beforeprint` event supplies a `Event` to a listener registered for this name.
   */
  beforeprint: Event;

  /**
   * The `beforeunload` event supplies a `BeforeUnloadEvent` to a listener registered for this name.
   */
  beforeunload: BeforeUnloadEvent;

  /**
   * The `gamepadconnected` event supplies a `GamepadEvent` to a listener registered for this name.
   */
  gamepadconnected: GamepadEvent;

  /**
   * The `gamepaddisconnected` event supplies a `GamepadEvent` to a listener registered for this name.
   */
  gamepaddisconnected: GamepadEvent;

  /**
   * The `hashchange` event supplies a `HashChangeEvent` to a listener registered for this name.
   */
  hashchange: HashChangeEvent;

  /**
   * The `languagechange` event supplies a `Event` to a listener registered for this name.
   */
  languagechange: Event;

  /**
   * The `message` event supplies a `MessageEvent` to a listener registered for this name.
   */
  message: MessageEvent;

  /**
   * The `messageerror` event supplies a `MessageEvent` to a listener registered for this name.
   */
  messageerror: MessageEvent;

  /**
   * The `offline` event supplies a `Event` to a listener registered for this name.
   */
  offline: Event;

  /**
   * The `online` event supplies a `Event` to a listener registered for this name.
   */
  online: Event;

  /**
   * The `pagehide` event supplies a `PageTransitionEvent` to a listener registered for this name.
   */
  pagehide: PageTransitionEvent;

  /**
   * The `pagereveal` event supplies a `PageRevealEvent` to a listener registered for this name.
   */
  pagereveal: PageRevealEvent;

  /**
   * The `pageshow` event supplies a `PageTransitionEvent` to a listener registered for this name.
   */
  pageshow: PageTransitionEvent;

  /**
   * The `pageswap` event supplies a `PageSwapEvent` to a listener registered for this name.
   */
  pageswap: PageSwapEvent;

  /**
   * The `popstate` event supplies a `PopStateEvent` to a listener registered for this name.
   */
  popstate: PopStateEvent;

  /**
   * The `rejectionhandled` event supplies a `PromiseRejectionEvent` to a listener registered for this name.
   */
  rejectionhandled: PromiseRejectionEvent;

  /**
   * The `storage` event supplies a `StorageEvent` to a listener registered for this name.
   */
  storage: StorageEvent;

  /**
   * The `unhandledrejection` event supplies a `PromiseRejectionEvent` to a listener registered for this name.
   */
  unhandledrejection: PromiseRejectionEvent;

  /**
   * The `unload` event supplies a `Event` to a listener registered for this name.
   */
  unload: Event;
}
