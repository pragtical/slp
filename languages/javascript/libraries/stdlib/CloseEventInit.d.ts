/**
 * Pass an options object to `new CloseEvent()`. Supported fields include `code`, `reason` and `wasClean`.
 */
declare class CloseEventInit extends EventInit {

  /**
   * An integer representing the _connection close code_ sent by the server. It defaults to `0`.
   */
  code: number;

  /**
   * A string containing a human-readable reason describing why the server closed the connection. It defaults to `''`
   */
  reason: string;

  /**
   * A boolean value indicating if the connection has been closed cleanly or not. It defaults to `false`.
   */
  wasClean: boolean;
}
