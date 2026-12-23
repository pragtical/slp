/**
 * Pass an options object to `new ErrorEvent()`. Supported fields include `colno`, `error`, `filename` and `lineno`.
 */
declare class ErrorEventInit extends EventInit {

  /**
   * An integer containing the column number of the script file on which the error occurred.
   */
  colno: number;

  /**
   * A JavaScript value, such as an `Error` or `DOMException`, representing the error associated with this event.
   */
  error: any;

  /**
   * A string containing the name of the script file in which the error occurred.
   */
  filename: string;

  /**
   * An integer containing the line number of the script file on which the error occurred.
   */
  lineno: number;

  /**
   * A string containing a human-readable error message describing the problem.
   */
  message: string;
}
