/**
 * Authenticator assertion response JSON interface. Members include `authenticatorData`, `clientDataJSON`, `signature` and `userHandle`.
 */
declare class AuthenticatorAssertionResponseJSON {

  /**
   * The `authenticatorData` read-only property of the `AuthenticatorAssertionResponse` interface returns an `ArrayBuffer` containing information from the authenticator such as the Relying Party ID Hash (rpIdHash), a signature counter, test of user presence, user verification flags, and any extensions processed by the authenticator.
   */
  authenticatorData: Base64URLString;

  /**
   * Required client data JSON for `AuthenticatorAssertionResponseJSON`. Supply the field as `clientDataJSON: Base64URLString`.
   */
  clientDataJSON: Base64URLString;

  /**
   * The `signature` read-only property of the `AuthenticatorAssertionResponse` interface is an `ArrayBuffer` object which is the signature of the authenticator for both `AuthenticatorAssertionResponse.authenticatorData` and a SHA-256 hash of the client data (`AuthenticatorAssertionResponse.clientDataJSON`).
   */
  signature: Base64URLString;

  /**
   * The `userHandle` read-only property of the `AuthenticatorAssertionResponse` interface is an `ArrayBuffer` object providing an opaque identifier for the given user. Such an identifier can be used by the relying party's server to link the user account with its corresponding credentials and other data.
   */
  userHandle: Base64URLString;
}
