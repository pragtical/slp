/**
 * The **`RemotePlayback`** interface of the Remote Playback API allows the page to detect availability of remote playback devices, then connect to and control playing on these devices.
 */
declare class RemotePlayback extends EventTarget {

  /**
   * Assign a callback for the `connect` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/RemotePlayback/connect_event)
   */
  onconnect: ((this: RemotePlayback, ev: Event) => any) | null;

  /**
   * Assign a callback for the `connecting` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/RemotePlayback/connecting_event)
   */
  onconnecting: ((this: RemotePlayback, ev: Event) => any) | null;

  /**
   * Assign a callback for the `disconnect` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/RemotePlayback/disconnect_event)
   */
  ondisconnect: ((this: RemotePlayback, ev: Event) => any) | null;

  /**
   * The **`state`** read-only property of the RemotePlayback interface returns the current state of the RemotePlayback connection.
   */
  state: RemotePlaybackState;

  /**
   * The **`cancelWatchAvailability()`** method of the RemotePlayback interface cancels the request to watch for one or all available devices.
   */
  cancelWatchAvailability(id?: number): Promise<void>;

  /**
   * The **`prompt()`** method of the RemotePlayback interface prompts the user to select an available remote playback device and give permission for the current media to be played using that device.
   */
  prompt(): Promise<void>;

  /**
   * The **`watchAvailability()`** method of the RemotePlayback interface watches the list of available remote playback devices and returns a Promise that resolves with the callbackId of a remote playback device.
   */
  watchAvailability(callback: RemotePlaybackAvailabilityCallback): Promise<number>;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: RemotePlayback, ev: RemotePlaybackEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: RemotePlayback, ev: RemotePlaybackEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `RemotePlayback`. Use it to inspect the instance API.
   */
  static prototype: RemotePlayback;

  /**
   * Construct an instance with `new RemotePlayback()`.
   *
   * The **`RemotePlayback`** interface of the Remote Playback API allows the page to detect availability of remote playback devices, then connect to and control playing on these devices.
   */
  constructor();
}
