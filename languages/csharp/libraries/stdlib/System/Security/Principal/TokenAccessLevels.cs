using System.Security.Principal;

/// <summary>Defines the privileges of the user account associated with the access token.</summary>
public enum TokenAccessLevels {

  /// <summary>The user can attach a primary token to a process.</summary>
  AssignPrimary,

  /// <summary>The user can duplicate the token.</summary>
  Duplicate,

  /// <summary>The user can impersonate a client.</summary>
  Impersonate,

  /// <summary>The user can query the token.</summary>
  Query,

  /// <summary>The user can query the source of the token.</summary>
  QuerySource,

  /// <summary>The user can enable or disable privileges in the token.</summary>
  AdjustPrivileges,

  /// <summary>The user can change the attributes of the groups in the token.</summary>
  AdjustGroups,

  /// <summary>The user can change the default owner, primary group, or discretionary access control list (DACL) of the token.</summary>
  AdjustDefault,

  /// <summary>The user can adjust the session identifier of the token.</summary>
  AdjustSessionId,

  /// <summary>The user has standard read rights and the `System.Security.Principal.TokenAccessLevels.Query` privilege for the token.</summary>
  Read,

  /// <summary>The user has standard write rights and the `System.Security.Principal.TokenAccessLevels.AdjustPrivileges`, `System.Security.Principal.TokenAccessLevels.AdjustGroups` and `System.Security.Principal.TokenAccessLevels.AdjustDefault` privileges for the token.</summary>
  Write,

  /// <summary>The user has all possible access to the token.</summary>
  AllAccess,

  /// <summary>The maximum value that can be assigned for the `System.Security.Principal.TokenAccessLevels` enumeration.</summary>
  MaximumAllowed,
}
