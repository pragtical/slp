/**
 * Public key credential request options JSON interface. Members include `allowCredentials`, `challenge`, `extensions` and `hints`.
 */
declare class PublicKeyCredentialRequestOptionsJSON {

  /**
   * An array of objects used to restrict the list of acceptable credentials. An empty array indicates that any credential is acceptable.
   */
  allowCredentials: PublicKeyCredentialDescriptorJSON[];

  /**
   * An `ArrayBuffer`, `TypedArray`, or `DataView` originating from the relying party's server and used as a cryptographic challenge. This value will be signed by the authenticator and the signature will be sent back as part of the `AuthenticatorAssertionResponse.signature` (available in the `response` property of the `PublicKeyCredential` object returned by a successful `get()` call).
   */
  challenge: Base64URLString;

  /**
   * An object containing properties representing the input values for any requested extensions. These extensions are used to specific additional processing by the client or authenticator during the authentication process. Examples include dealing with legacy FIDO API credentials, and evaluating outputs from a pseudo-random function (PRF) associated with a credential.
   */
  extensions: AuthenticationExtensionsClientInputsJSON;

  /**
   * An array of strings providing hints as to what UI the browser should provide for the user to authenticate with an existing public key credential.
   */
  hints: string[];

  /**
   * Optional rp ID for `PublicKeyCredentialRequestOptionsJSON`. Supply the field as `rpId: string`.
   */
  rpId: string;

  /**
   * A numerical hint, in milliseconds, indicating the time the relying party is willing to wait for the retrieval operation to complete. This hint may be overridden by the browser.
   */
  timeout: number;

  /**
   * A string specifying the relying party's requirements for user verification of the authentication process. This verification is initiated by the authenticator, which will request the user to provide an available factor (for example a PIN or a biometric input of some kind).
   */
  userVerification: string;
}
