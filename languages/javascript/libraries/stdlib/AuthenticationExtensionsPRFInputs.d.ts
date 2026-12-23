/**
 * Authentication extensions prf inputs interface. Members include `eval` and `evalByCredential`.
 */
declare class AuthenticationExtensionsPRFInputs {

  /**
   * Optional eval for `AuthenticationExtensionsPRFInputs`. Supply the field as `eval: AuthenticationExtensionsPRFValues`.
   */
  eval: AuthenticationExtensionsPRFValues;

  /**
   * Optional eval by credential for `AuthenticationExtensionsPRFInputs`. Supply the field as `evalByCredential: Record<string, AuthenticationExtensionsPRFValues>`.
   */
  evalByCredential: Record<string, AuthenticationExtensionsPRFValues>;
}
