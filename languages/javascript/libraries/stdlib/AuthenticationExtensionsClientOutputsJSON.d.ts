/**
 * Authentication extensions client outputs JSON interface. Members include `appid`, `credProps`, `largeBlob` and `prf`.
 */
declare class AuthenticationExtensionsClientOutputsJSON {

  /**
   * Optional appid for `AuthenticationExtensionsClientOutputsJSON`. Supply the field as `appid: boolean`.
   */
  appid: boolean;

  /**
   * Optional cred props for `AuthenticationExtensionsClientOutputsJSON`. Supply the field as `credProps: CredentialPropertiesOutput`.
   */
  credProps: CredentialPropertiesOutput;

  /**
   * Optional large blob for `AuthenticationExtensionsClientOutputsJSON`. Supply the field as `largeBlob: AuthenticationExtensionsLargeBlobOutputsJSON`.
   */
  largeBlob: AuthenticationExtensionsLargeBlobOutputsJSON;

  /**
   * Optional prf for `AuthenticationExtensionsClientOutputsJSON`. Supply the field as `prf: AuthenticationExtensionsPRFOutputsJSON`.
   */
  prf: AuthenticationExtensionsPRFOutputsJSON;
}
