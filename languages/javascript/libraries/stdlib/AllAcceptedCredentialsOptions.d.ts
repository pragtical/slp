/**
 * Options for all accepted credentials. Include `allAcceptedCredentialIds`, `rpId` and `userId`.
 */
declare class AllAcceptedCredentialsOptions {

  /**
   * An array of base64url-encoded strings representing the `id`s of the credentials that are still valid.
   */
  allAcceptedCredentialIds: Base64URLString[];

  /**
   * Required rp ID for `AllAcceptedCredentialsOptions`. Supply the field as `rpId: string`.
   */
  rpId: string;

  /**
   * Required user ID for `AllAcceptedCredentialsOptions`. Supply the field as `userId: Base64URLString`.
   */
  userId: Base64URLString;
}
