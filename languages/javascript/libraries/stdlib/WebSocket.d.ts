/**
 * The **`WebSocket`** object provides the API for creating and managing a WebSocket connection to a server, as well as for sending and receiving data on the connection.
 */
declare class WebSocket extends EventTarget {

  /**
   * The **`WebSocket.binaryType`** property controls the type of binary data being received over the WebSocket connection.
   */
  binaryType: BinaryType;

  /**
   * The **`WebSocket.bufferedAmount`** read-only property returns the number of bytes of data that have been queued using calls to send() but not yet transmitted to the network. This value resets to zero once all queued data has been sent. This value does not reset to zero when the connection is closed; if you keep calling send(), this will continue to climb.
   */
  bufferedAmount: number;

  /**
   * The **`WebSocket.extensions`** read-only property returns the extensions selected by the server. This is currently only the empty string or a list of extensions as negotiated by the connection.
   */
  extensions: string;

  /**
   * Assign a callback for the `close` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebSocket/close_event)
   */
  onclose: ((this: WebSocket, ev: CloseEvent) => any) | null;

  /**
   * Assign a callback for the `error` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebSocket/error_event)
   */
  onerror: ((this: WebSocket, ev: Event) => any) | null;

  /**
   * Assign a callback for the `message` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebSocket/message_event)
   */
  onmessage: ((this: WebSocket, ev: MessageEvent) => any) | null;

  /**
   * Assign a callback for the `open` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.
   *
   * [MDN Reference](https://developer.mozilla.org/docs/Web/API/WebSocket/open_event)
   */
  onopen: ((this: WebSocket, ev: Event) => any) | null;

  /**
   * The **`WebSocket.protocol`** read-only property returns the name of the sub-protocol the server selected; this will be one of the strings specified in the protocols parameter when creating the WebSocket object, or the empty string if no connection is established.
   */
  protocol: string;

  /**
   * The **`WebSocket.readyState`** read-only property returns the current state of the WebSocket connection.
   */
  readyState: 0 | 1 | 2 | 3;

  /**
   * The **`WebSocket.url`** read-only property returns the absolute URL of the WebSocket as resolved by the constructor.
   */
  url: string;

  /**
   * The **`WebSocket.close()`** method closes the WebSocket connection or connection attempt, if any. If the connection is already CLOSED, this method does nothing.
   */
  close(code?: number, reason?: string): void;

  /**
   * The **`WebSocket.send()`** method enqueues the specified data to be transmitted to the server over the WebSocket connection, increasing the value of bufferedAmount by the number of bytes needed to contain the data. If the data can't be sent (for example, because it needs to be buffered but the buffer is full), the socket is closed automatically. The browser will throw an exception if you call send() when the connection is in the CONNECTING state. If you call send() when the connection is in the CLOSING or CLOSED states, the browser will silently discard the data.
   */
  send(data: BufferSource | Blob | string): void;

  /**
   * Named value for connecting on `WebSocket`. Compare against `WebSocket.CONNECTING` to avoid depending on the numeric code.
   */
  CONNECTING: 0;

  /**
   * Named value for open on `WebSocket`. Compare against `WebSocket.OPEN` to avoid depending on the numeric code.
   */
  OPEN: 1;

  /**
   * Named value for closing on `WebSocket`. Compare against `WebSocket.CLOSING` to avoid depending on the numeric code.
   */
  CLOSING: 2;

  /**
   * Named value for closed on `WebSocket`. Compare against `WebSocket.CLOSED` to avoid depending on the numeric code.
   */
  CLOSED: 3;

  /**
   * Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.
   */
  addEventListener(type: K, listener: (this: WebSocket, ev: WebSocketEventMap[K]) => any, options?: boolean | AddEventListenerOptions): void;

  /**
   * Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call.
   */
  addEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | AddEventListenerOptions): void;

  /**
   * Remove a typed listener for the selected event. Supply the original callback and the same capture setting.
   */
  removeEventListener(type: K, listener: (this: WebSocket, ev: WebSocketEventMap[K]) => any, options?: boolean | EventListenerOptions): void;

  /**
   * Detach the listener registered for this event name. The function reference and capture flag must match the original registration.
   */
  removeEventListener(type: string, listener: EventListenerOrEventListenerObject, options?: boolean | EventListenerOptions): void;

  /**
   * Prototype shared by instances of `WebSocket`. Use it to inspect the instance API.
   */
  static prototype: WebSocket;

  /**
   * Construct an instance with `new WebSocket(url, protocols)`.
   *
   * The **`WebSocket`** object provides the API for creating and managing a WebSocket connection to a server, as well as for sending and receiving data on the connection.
   */
  constructor(url: string | URL, protocols?: string | string[]);

  /**
   * Named value for connecting on `WebSocket`. Compare against `WebSocket.CONNECTING` to avoid depending on the numeric code.
   */
  static CONNECTING: 0;

  /**
   * Named value for open on `WebSocket`. Compare against `WebSocket.OPEN` to avoid depending on the numeric code.
   */
  static OPEN: 1;

  /**
   * Named value for closing on `WebSocket`. Compare against `WebSocket.CLOSING` to avoid depending on the numeric code.
   */
  static CLOSING: 2;

  /**
   * Named value for closed on `WebSocket`. Compare against `WebSocket.CLOSED` to avoid depending on the numeric code.
   */
  static CLOSED: 3;
}
