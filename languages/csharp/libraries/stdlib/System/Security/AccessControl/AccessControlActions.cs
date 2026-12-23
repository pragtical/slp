using System.Security.AccessControl;

/// <summary>Specifies the actions that are permitted for securable objects.</summary>
public enum AccessControlActions {

  /// <summary>Specifies no access.</summary>
  None,

  /// <summary>Specifies read-only access.</summary>
  View,

  /// <summary>Specifies write-only access.</summary>
  Change,
}
