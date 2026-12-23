/**
 * Authentication extensions client outputs interface. Returned by `PublicKeyCredential.getClientExtensionResults()`.
 */
declare class AuthenticationExtensionsClientOutputs {

  /**
   * Optional appid for `AuthenticationExtensionsClientOutputs`. Returned by `PublicKeyCredential.getClientExtensionResults()`.
   */
  appid: boolean;

  /**
   * Optional cred props for `AuthenticationExtensionsClientOutputs`. Returned by `PublicKeyCredential.getClientExtensionResults()`.
   */
  credProps: CredentialPropertiesOutput;

  /**
   * Optional hmac create secret for `AuthenticationExtensionsClientOutputs`. Returned by `PublicKeyCredential.getClientExtensionResults()`.
   */
  hmacCreateSecret: boolean;

  /**
   * Optional large blob for `AuthenticationExtensionsClientOutputs`. Returned by `PublicKeyCredential.getClientExtensionResults()`.
   */
  largeBlob: AuthenticationExtensionsLargeBlobOutputs;

  /**
   * Optional prf for `AuthenticationExtensionsClientOutputs`. Returned by `PublicKeyCredential.getClientExtensionResults()`.
   */
  prf: AuthenticationExtensionsPRFOutputs;
}
