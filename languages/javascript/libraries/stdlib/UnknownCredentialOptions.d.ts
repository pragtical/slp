/**
 * Options for unknown credential. Include `credentialId` and `rpId`.
 */
declare class UnknownCredentialOptions {

  /**
   * A base64url-encoded string representing the `id` of the credential that was unrecognized.
   */
  credentialId: Base64URLString;

  /**
   * Required rp ID for `UnknownCredentialOptions`. Supply the field as `rpId: string`.
   */
  rpId: string;
}
