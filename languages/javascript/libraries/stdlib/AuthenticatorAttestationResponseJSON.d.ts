/**
 * Authenticator attestation response JSON interface. Members include `attestationObject`, `authenticatorData`, `clientDataJSON` and `publicKey`.
 */
declare class AuthenticatorAttestationResponseJSON {

  /**
   * The `attestationObject` property of the `AuthenticatorAttestationResponse` interface returns an `ArrayBuffer` containing the new public key, as well as signature over the entire `attestationObject` with a private key that is stored in the authenticator when it is manufactured.
   */
  attestationObject: Base64URLString;

  /**
   * Required authenticator data for `AuthenticatorAttestationResponseJSON`. Supply the field as `authenticatorData: Base64URLString`.
   */
  authenticatorData: Base64URLString;

  /**
   * Required client data JSON for `AuthenticatorAttestationResponseJSON`. Supply the field as `clientDataJSON: Base64URLString`.
   */
  clientDataJSON: Base64URLString;

  /**
   * Optional public key for `AuthenticatorAttestationResponseJSON`. Supply the field as `publicKey: Base64URLString`.
   */
  publicKey: Base64URLString;

  /**
   * Required public key algorithm for `AuthenticatorAttestationResponseJSON`. Supply the field as `publicKeyAlgorithm: COSEAlgorithmIdentifier`.
   */
  publicKeyAlgorithm: COSEAlgorithmIdentifier;

  /**
   * Required transports for `AuthenticatorAttestationResponseJSON`. Supply the field as `transports: string[]`.
   */
  transports: string[];
}
