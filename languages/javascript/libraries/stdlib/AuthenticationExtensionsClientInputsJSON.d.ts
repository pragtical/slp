/**
 * Authentication extensions client inputs JSON interface. Members include `appid`, `credProps`, `largeBlob` and `prf`.
 */
declare class AuthenticationExtensionsClientInputsJSON {

  /**
   * Optional appid for `AuthenticationExtensionsClientInputsJSON`. Supply the field as `appid: string`.
   */
  appid: string;

  /**
   * Optional cred props for `AuthenticationExtensionsClientInputsJSON`. Supply the field as `credProps: boolean`.
   */
  credProps: boolean;

  /**
   * Optional large blob for `AuthenticationExtensionsClientInputsJSON`. Supply the field as `largeBlob: AuthenticationExtensionsLargeBlobInputsJSON`.
   */
  largeBlob: AuthenticationExtensionsLargeBlobInputsJSON;

  /**
   * Optional prf for `AuthenticationExtensionsClientInputsJSON`. Supply the field as `prf: AuthenticationExtensionsPRFInputsJSON`.
   */
  prf: AuthenticationExtensionsPRFInputsJSON;
}
