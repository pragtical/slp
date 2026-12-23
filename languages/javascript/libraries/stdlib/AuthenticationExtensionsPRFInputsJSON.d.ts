/**
 * Authentication extensions prf inputs JSON interface. Members include `eval` and `evalByCredential`.
 */
declare class AuthenticationExtensionsPRFInputsJSON {

  /**
   * Optional eval for `AuthenticationExtensionsPRFInputsJSON`. Supply the field as `eval: AuthenticationExtensionsPRFValuesJSON`.
   */
  eval: AuthenticationExtensionsPRFValuesJSON;

  /**
   * Optional eval by credential for `AuthenticationExtensionsPRFInputsJSON`. Supply the field as `evalByCredential: Record<string, AuthenticationExtensionsPRFValuesJSON>`.
   */
  evalByCredential: Record<string, AuthenticationExtensionsPRFValuesJSON>;
}
