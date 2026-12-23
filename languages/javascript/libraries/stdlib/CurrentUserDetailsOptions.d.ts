/**
 * Options for current user details. Include `displayName`, `name`, `rpId` and `userId`.
 */
declare class CurrentUserDetailsOptions {

  /**
   * A string representing the updated user `displayName`.
   */
  displayName: string;

  /**
   * Required name for `CurrentUserDetailsOptions`. Supply the field as `name: string`.
   */
  name: string;

  /**
   * Required rp ID for `CurrentUserDetailsOptions`. Supply the field as `rpId: string`.
   */
  rpId: string;

  /**
   * Required user ID for `CurrentUserDetailsOptions`. Supply the field as `userId: Base64URLString`.
   */
  userId: Base64URLString;
}
