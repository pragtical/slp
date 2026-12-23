using System.Security.AccessControl;

/// <summary>Specifies whether an `System.Security.AccessControl.AccessRule` object is used to allow or deny access. These values are not flags, and they cannot be combined.</summary>
public enum AccessControlType {

  /// <summary>The `System.Security.AccessControl.AccessRule` object is used to allow access to a secured object.</summary>
  Allow,

  /// <summary>The `System.Security.AccessControl.AccessRule` object is used to deny access to a secured object.</summary>
  Deny,
}
