/**
 * The **`SecurityPolicyViolationEvent`** interface inherits from Event, and represents the event object of a securitypolicyviolation event sent on an Element, Document, or worker when its Content Security Policy (CSP) is violated.
 */
declare class SecurityPolicyViolationEvent extends Event {

  /**
   * The **`blockedURI`** read-only property of the SecurityPolicyViolationEvent interface is a string representing the URI of the resource that was blocked because it violates a Content Security Policy (CSP).
   */
  blockedURI: string;

  /**
   * The **`columnNumber`** read-only property of the SecurityPolicyViolationEvent interface is the column number in the document or worker script at which the Content Security Policy (CSP) violation occurred.
   */
  columnNumber: number;

  /**
   * The **`disposition`** read-only property of the SecurityPolicyViolationEvent interface indicates how the violated Content Security Policy (CSP) is configured to be treated by the user agent.
   */
  disposition: SecurityPolicyViolationEventDisposition;

  /**
   * The **`documentURI`** read-only property of the SecurityPolicyViolationEvent interface is a string representing the URI of the document or worker in which the Content Security Policy (CSP) violation occurred.
   */
  documentURI: string;

  /**
   * The **`effectiveDirective`** read-only property of the SecurityPolicyViolationEvent interface is a string representing the Content Security Policy (CSP) directive that was violated.
   */
  effectiveDirective: string;

  /**
   * The **`lineNumber`** read-only property of the SecurityPolicyViolationEvent interface is the line number in the document or worker script at which the Content Security Policy (CSP) violation occurred.
   */
  lineNumber: number;

  /**
   * The **`originalPolicy`** read-only property of the SecurityPolicyViolationEvent interface is a string containing the Content Security Policy (CSP) whose enforcement uncovered the violation.
   */
  originalPolicy: string;

  /**
   * The **`referrer`** read-only property of the SecurityPolicyViolationEvent interface is a string representing the referrer for the resources whose Content Security Policy (CSP) was violated. This will be a URL or null.
   */
  referrer: string;

  /**
   * The **`sample`** read-only property of the SecurityPolicyViolationEvent interface is a string representing a sample of the resource that caused the Content Security Policy (CSP) violation.
   */
  sample: string;

  /**
   * The **`sourceFile`** read-only property of the SecurityPolicyViolationEvent interface is a string representing the URL of the script in which the Content Security Policy (CSP) violation occurred.
   */
  sourceFile: string;

  /**
   * The **`statusCode`** read-only property of the SecurityPolicyViolationEvent interface is a number representing the HTTP status code of the window or worker in which the Content Security Policy (CSP) violation occurred.
   */
  statusCode: number;

  /**
   * The **`violatedDirective`** read-only property of the SecurityPolicyViolationEvent interface is a string representing the Content Security Policy (CSP) directive that was violated.
   */
  violatedDirective: string;

  /**
   * Prototype shared by instances of `SecurityPolicyViolationEvent`. Use it to inspect the instance API.
   */
  static prototype: SecurityPolicyViolationEvent;

  /**
   * Construct an instance with `new SecurityPolicyViolationEvent(type, eventInitDict)`.
   *
   * The **`SecurityPolicyViolationEvent`** interface inherits from Event, and represents the event object of a securitypolicyviolation event sent on an Element, Document, or worker when its Content Security Policy (CSP) is violated.
   */
  constructor(type: string, eventInitDict?: SecurityPolicyViolationEventInit);
}
