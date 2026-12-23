/**
 * The **`ErrorEvent`** interface represents events providing information related to errors in scripts or in files.
 */
declare class ErrorEvent extends Event {

  /**
   * The **`colno`** read-only property of the ErrorEvent interface returns an integer containing the column number of the script file on which the error occurred.
   */
  colno: number;

  /**
   * The **`error`** read-only property of the ErrorEvent interface returns a JavaScript value, such as an Error or DOMException, representing the error associated with this event.
   */
  error: any;

  /**
   * The **`filename`** read-only property of the ErrorEvent interface returns a string containing the name of the script file in which the error occurred.
   */
  filename: string;

  /**
   * The **`lineno`** read-only property of the ErrorEvent interface returns an integer containing the line number of the script file on which the error occurred.
   */
  lineno: number;

  /**
   * The **`message`** read-only property of the ErrorEvent interface returns a string containing a human-readable error message describing the problem.
   */
  message: string;

  /**
   * Prototype shared by instances of `ErrorEvent`. Use it to inspect the instance API.
   */
  static prototype: ErrorEvent;

  /**
   * Construct an instance with `new ErrorEvent(type, eventInitDict)`.
   *
   * The **`ErrorEvent`** interface represents events providing information related to errors in scripts or in files.
   */
  constructor(type: string, eventInitDict?: ErrorEventInit);
}
