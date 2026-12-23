/**
 * The **`MessageEvent`** interface represents a message received by a target object.
 */
declare class MessageEvent extends Event {

  /**
   * The **`data`** read-only property of the MessageEvent interface represents the data sent by the message emitter.
   */
  data: T;

  /**
   * The **`lastEventId`** read-only property of the MessageEvent interface is a string representing a unique ID for the event.
   */
  lastEventId: string;

  /**
   * The **`origin`** read-only property of the MessageEvent interface is a string representing the origin of the message emitter.
   */
  origin: string;

  /**
   * The **`ports`** read-only property of the MessageEvent interface is an array of MessagePort objects containing all MessagePort objects sent with the message, in order.
   */
  ports: ReadonlyArray<MessagePort>;

  /**
   * The **`source`** read-only property of the MessageEvent interface is a MessageEventSource (which can be a WindowProxy, MessagePort, or ServiceWorker object) representing the message emitter.
   */
  source: MessageEventSource | null;

  /**
   * Init message event on `MessageEvent`. Invoke on an existing instance.
   */
  initMessageEvent(type: string, bubbles?: boolean, cancelable?: boolean, data?: any, origin?: string, lastEventId?: string, source?: MessageEventSource | null, ports?: MessagePort[]): void;

  /**
   * Init message event on `MessageEvent`. Invoke on an existing instance.
   */
  initMessageEvent(type: string, bubbles?: boolean, cancelable?: boolean, data?: any, origin?: string, lastEventId?: string, source?: MessageEventSource | null, ports?: Iterable<MessagePort>): void;

  /**
   * Prototype shared by instances of `MessageEvent`. Use it to inspect the instance API.
   */
  static prototype: MessageEvent;

  /**
   * Construct an instance with `new MessageEvent(type, eventInitDict)`.
   *
   * The **`MessageEvent`** interface represents a message received by a target object.
   */
  constructor(type: string, eventInitDict?: MessageEventInit<T>);
}
