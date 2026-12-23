/**
 * Authentication extensions client inputs interface. Members include `appid`, `credProps`, `credentialProtectionPolicy` and `enforceCredentialProtectionPolicy`.
 */
declare class AuthenticationExtensionsClientInputs {

  /**
   * Optional appid for `AuthenticationExtensionsClientInputs`. Supply the field as `appid: string`.
   */
  appid: string;

  /**
   * Optional cred props for `AuthenticationExtensionsClientInputs`. Supply the field as `credProps: boolean`.
   */
  credProps: boolean;

  /**
   * Optional credential protection policy for `AuthenticationExtensionsClientInputs`. Supply the field as `credentialProtectionPolicy: string`.
   */
  credentialProtectionPolicy: string;

  /**
   * Optional enforce credential protection policy for `AuthenticationExtensionsClientInputs`. Supply the field as `enforceCredentialProtectionPolicy: boolean`.
   */
  enforceCredentialProtectionPolicy: boolean;

  /**
   * Optional hmac create secret for `AuthenticationExtensionsClientInputs`. Supply the field as `hmacCreateSecret: boolean`.
   */
  hmacCreateSecret: boolean;

  /**
   * Optional large blob for `AuthenticationExtensionsClientInputs`. Supply the field as `largeBlob: AuthenticationExtensionsLargeBlobInputs`.
   */
  largeBlob: AuthenticationExtensionsLargeBlobInputs;

  /**
   * Optional minimum pin length for `AuthenticationExtensionsClientInputs`. Supply the field as `minPinLength: boolean`.
   */
  minPinLength: boolean;

  /**
   * Optional prf for `AuthenticationExtensionsClientInputs`. Supply the field as `prf: AuthenticationExtensionsPRFInputs`.
   */
  prf: AuthenticationExtensionsPRFInputs;
}
