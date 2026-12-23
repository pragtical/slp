/**
 * The **`AuthenticatorAttestationResponse`** interface of the Web Authentication API is the result of a WebAuthn credential registration. It contains information about the credential that the server needs to perform WebAuthn assertions, such as its credential ID and public key. Available only in secure contexts.
 */
declare class AuthenticatorAttestationResponse extends AuthenticatorResponse {

  /**
   * The **`attestationObject`** property of the AuthenticatorAttestationResponse interface returns an ArrayBuffer containing the new public key, as well as signature over the entire attestationObject with a private key that is stored in the authenticator when it is manufactured.
   */
  attestationObject: ArrayBuffer;

  /**
   * The **`getAuthenticatorData()`** method of the AuthenticatorAttestationResponse interface returns an ArrayBuffer containing the authenticator data contained within the AuthenticatorAttestationResponse.attestationObject property.
   */
  getAuthenticatorData(): ArrayBuffer;

  /**
   * The **`getPublicKey()`** method of the AuthenticatorAttestationResponse interface returns an ArrayBuffer containing the DER SubjectPublicKeyInfo of the new credential (see Subject Public Key Info), or null if this is not available.
   */
  getPublicKey(): ArrayBuffer | null;

  /**
   * The **`getPublicKeyAlgorithm()`** method of the AuthenticatorAttestationResponse interface returns a number that is equal to a COSE Algorithm Identifier, representing the cryptographic algorithm used for the new credential.
   */
  getPublicKeyAlgorithm(): COSEAlgorithmIdentifier;

  /**
   * The **`getTransports()`** method of the AuthenticatorAttestationResponse interface returns an array of strings describing the different transports which may be used by the authenticator.
   */
  getTransports(): string[];

  /**
   * Prototype shared by instances of `AuthenticatorAttestationResponse`. Use it to inspect the instance API.
   */
  static prototype: AuthenticatorAttestationResponse;

  /**
   * Construct an instance with `new AuthenticatorAttestationResponse()`.
   *
   * The **`AuthenticatorAttestationResponse`** interface of the Web Authentication API is the result of a WebAuthn credential registration. It contains information about the credential that the server needs to perform WebAuthn assertions, such as its credential ID and public key. Available only in secure contexts.
   */
  constructor();
}
