/**
 * Options for permission. Pass to `Permissions.query()`. Include `name`.
 */
declare class PermissionDescriptor {

  /**
   * A string containing the name of the API whose permissions you want to query, such as `camera`, `bluetooth`, `microphone`, `geolocation` (see `Permissions` for a more complete list).
   */
  name: PermissionName;
}
