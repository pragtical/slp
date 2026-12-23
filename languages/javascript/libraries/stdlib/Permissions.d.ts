/**
 * The **`Permissions`** interface of the Permissions API provides the core Permission API functionality, such as methods for querying and revoking permissions
 */
declare class Permissions {

  /**
   * The **`query()`** method of the Permissions interface returns the state of a user permission on the global scope.
   */
  query(permissionDesc: PermissionDescriptor): Promise<PermissionStatus>;

  /**
   * Prototype shared by instances of `Permissions`. Use it to inspect the instance API.
   */
  static prototype: Permissions;

  /**
   * Construct an instance with `new Permissions()`.
   *
   * The **`Permissions`** interface of the Permissions API provides the core Permission API functionality, such as methods for querying and revoking permissions
   */
  constructor();
}
