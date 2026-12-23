/**
 * Pass an options object to `new MessageEvent()`. Supported fields include `data`, `lastEventId`, `origin` and `ports`.
 */
declare class MessageEventInit extends EventInit {

  /**
   * The data you want contained in the MessageEvent.
   */
  data: T;

  /**
   * A string representing a unique ID for the event.
   */
  lastEventId: string;

  /**
   * A string representing the origin of the message emitter.
   */
  origin: string;

  /**
   * An array of `MessagePort` objects containing all `MessagePort` objects sent with the message, in order.
   */
  ports: MessagePort[];

  /**
   * Set the initial `source` value for `MessageEvent`. The `source` read-only property of the `MessageEvent` interface is a `MessageEventSource` (which can be a `WindowProxy`, `MessagePort`, or `ServiceWorker` object) representing the message emitter.
   */
  source: MessageEventSource | null;
}
