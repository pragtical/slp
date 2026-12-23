/**
 * Available only in secure contexts.
 */
declare class DigitalCredential extends Credential {

  /**
   * Check whether this browser permits the named digital credential protocol before requesting credentials.
   */
  data: any;

  /**
   * Check whether this browser permits the named digital credential protocol before requesting credentials.
   */
  protocol: string;

  /**
   * Check whether this browser permits the named digital credential protocol before requesting credentials.
   */
  toJSON(): any;

  /**
   * Check whether this browser permits the named digital credential protocol before requesting credentials.
   */
  static prototype: DigitalCredential;

  /**
   * Construct an instance with `new DigitalCredential()`.
   *
   * Available only in secure contexts.
   */
  constructor();

  /**
   * Check whether this browser permits the named digital credential protocol before requesting credentials.
   */
  static userAgentAllowsProtocol(protocol: string): boolean;
}
