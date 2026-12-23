/**
 * Pass an options object to `new SecurityPolicyViolationEvent()`. Supported fields include `blockedURI`, `columnNumber`, `disposition` and `documentURI`.
 */
declare class SecurityPolicyViolationEventInit extends EventInit {

  /**
   * The `blockedURI` of the `SecurityPolicyViolationEvent`.
   */
  blockedURI: string;

  /**
   * The `columnNumber` of the `SecurityPolicyViolationEvent`.
   */
  columnNumber: number;

  /**
   * The `disposition` of the `SecurityPolicyViolationEvent`.
   */
  disposition: SecurityPolicyViolationEventDisposition;

  /**
   * The `documentURI` of the `SecurityPolicyViolationEvent`.
   */
  documentURI: string;

  /**
   * The `effectiveDirective` of the `SecurityPolicyViolationEvent`.
   */
  effectiveDirective: string;

  /**
   * The `lineNumber` of the `SecurityPolicyViolationEvent`.
   */
  lineNumber: number;

  /**
   * The `originalPolicy` of the `SecurityPolicyViolationEvent`.
   */
  originalPolicy: string;

  /**
   * The `referrer` of the `SecurityPolicyViolationEvent`.
   */
  referrer: string;

  /**
   * The `sample` of the `SecurityPolicyViolationEvent`.
   */
  sample: string;

  /**
   * The `sourceFile` of the `SecurityPolicyViolationEvent`.
   */
  sourceFile: string;

  /**
   * The `statusCode` of the `SecurityPolicyViolationEvent`.
   */
  statusCode: number;

  /**
   * The `violatedDirective` of the `SecurityPolicyViolationEvent`.
   */
  violatedDirective: string;
}
