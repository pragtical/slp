/**
 * A **`CloseEvent`** is sent to clients using WebSockets when the connection is closed. This is delivered to the listener indicated by the WebSocket object's onclose attribute.
 */
declare class CloseEvent extends Event {

  /**
   * The **`code`** read-only property of the CloseEvent interface returns a WebSocket connection close code indicating the reason the connection was closed.
   */
  code: number;

  /**
   * The **`reason`** read-only property of the CloseEvent interface returns the WebSocket connection close reason the server gave for closing the connection; that is, a concise human-readable prose explanation for the closure.
   */
  reason: string;

  /**
   * The **`wasClean`** read-only property of the CloseEvent interface returns true if the connection closed cleanly.
   */
  wasClean: boolean;

  /**
   * Prototype shared by instances of `CloseEvent`. Use it to inspect the instance API.
   */
  static prototype: CloseEvent;

  /**
   * Construct an instance with `new CloseEvent(type, eventInitDict)`.
   *
   * A **`CloseEvent`** is sent to clients using WebSockets when the connection is closed. This is delivered to the listener indicated by the WebSocket object's onclose attribute.
   */
  constructor(type: string, eventInitDict?: CloseEventInit);
}
