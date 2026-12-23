/**
 * The **`AuthenticatorAssertionResponse`** interface of the Web Authentication API contains a digital signature from the private key of a particular WebAuthn credential. The relying party's server can verify this signature to authenticate a user, for example when they sign in. Available only in secure contexts.
 */
declare class AuthenticatorAssertionResponse extends AuthenticatorResponse {

  /**
   * The **`authenticatorData`** property of the AuthenticatorAssertionResponse interface returns an ArrayBuffer containing information from the authenticator such as the Relying Party ID Hash (rpIdHash), a signature counter, test of user presence, user verification flags, and any extensions processed by the authenticator.
   */
  authenticatorData: ArrayBuffer;

  /**
   * The **`signature`** read-only property of the AuthenticatorAssertionResponse interface is an ArrayBuffer object which is the signature of the authenticator for both AuthenticatorAssertionResponse.authenticatorData and a SHA-256 hash of the client data (AuthenticatorAssertionResponse.clientDataJSON).
   */
  signature: ArrayBuffer;

  /**
   * The **`userHandle`** read-only property of the AuthenticatorAssertionResponse interface is an ArrayBuffer object providing an opaque identifier for the given user. Such an identifier can be used by the relying party's server to link the user account with its corresponding credentials and other data.
   */
  userHandle: ArrayBuffer | null;

  /**
   * Prototype shared by instances of `AuthenticatorAssertionResponse`. Use it to inspect the instance API.
   */
  static prototype: AuthenticatorAssertionResponse;

  /**
   * Construct an instance with `new AuthenticatorAssertionResponse()`.
   *
   * The **`AuthenticatorAssertionResponse`** interface of the Web Authentication API contains a digital signature from the private key of a particular WebAuthn credential. The relying party's server can verify this signature to authenticate a user, for example when they sign in. Available only in secure contexts.
   */
  constructor();
}
