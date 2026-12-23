/**
 * Registration response JSON interface. Returned by `PublicKeyCredential.toJSON()`.
 */
declare class RegistrationResponseJSON {

  /**
   * Optional authenticator attachment for `RegistrationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  authenticatorAttachment: string;

  /**
   * Required client extension results for `RegistrationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  clientExtensionResults: AuthenticationExtensionsClientOutputsJSON;

  /**
   * Required ID for `RegistrationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  id: string;

  /**
   * Required raw ID for `RegistrationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  rawId: Base64URLString;

  /**
   * Required response for `RegistrationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  response: AuthenticatorAttestationResponseJSON;

  /**
   * Required type for `RegistrationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  type: string;
}
