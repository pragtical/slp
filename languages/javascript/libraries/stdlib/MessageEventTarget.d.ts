/**
 * Message event target interface. Members include `onmessage`, `onmessageerror`, `addEventListener` and `removeEventListener`.
 */
declare class MessageEventTarget {

  /**
   * Assign a callback for the `message` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/DedicatedWorkerGlobalScope/message_event)
   */
  onmessage: ((this: T, ev: MessageEvent) => any) | null;

  /**
   * Assign a callback for the `messageerror` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/DedicatedWorkerGlobalScope/messageerror_event)
   */
  onmessageerror: ((this: T, ev: MessageEvent) => any) | null;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: T, ev: MessageEventTargetEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: T, ev: MessageEventTargetEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;
}
