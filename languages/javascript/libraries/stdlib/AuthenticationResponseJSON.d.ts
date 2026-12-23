/**
 * Authentication response JSON interface. Returned by `PublicKeyCredential.toJSON()`.
 */
declare class AuthenticationResponseJSON {

  /**
   * Optional authenticator attachment for `AuthenticationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  authenticatorAttachment: string;

  /**
   * Required client extension results for `AuthenticationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  clientExtensionResults: AuthenticationExtensionsClientOutputsJSON;

  /**
   * Required ID for `AuthenticationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  id: string;

  /**
   * Required raw ID for `AuthenticationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  rawId: Base64URLString;

  /**
   * Required response for `AuthenticationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  response: AuthenticatorAssertionResponseJSON;

  /**
   * Required type for `AuthenticationResponseJSON`. Returned by `PublicKeyCredential.toJSON()`.
   */
  type: string;
}
