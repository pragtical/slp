/**
 * Options for client query. Supported fields include `includeUncontrolled` and `type`.
 */
declare class ClientQueryOptions {

  /**
   * A boolean value — if set to
   */
  includeUncontrolled: boolean;

  /**
   * Optional type for `ClientQueryOptions`. Supply the field as `type: ClientTypes`.
   */
  type: ClientTypes;
}
