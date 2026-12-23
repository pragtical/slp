/**
 * Authenticator selection criteria interface. Members include `authenticatorAttachment`, `requireResidentKey`, `residentKey` and `userVerification`.
 */
declare class AuthenticatorSelectionCriteria {

  /**
   * Optional authenticator attachment for `AuthenticatorSelectionCriteria`. Supply the field as `authenticatorAttachment: AuthenticatorAttachment`.
   */
  authenticatorAttachment: AuthenticatorAttachment;

  /**
   * Optional require resident key for `AuthenticatorSelectionCriteria`. Supply the field as `requireResidentKey: boolean`.
   */
  requireResidentKey: boolean;

  /**
   * Optional resident key for `AuthenticatorSelectionCriteria`. Supply the field as `residentKey: ResidentKeyRequirement`.
   */
  residentKey: ResidentKeyRequirement;

  /**
   * A string specifying the relying party's requirements for user verification of the authentication process. This verification is initiated by the authenticator, which will request the user to provide an available factor (for example a PIN or a biometric input of some kind).
   */
  userVerification: UserVerificationRequirement;
}
