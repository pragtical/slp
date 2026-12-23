using System.IO;

/// <summary>Represents the Unix filesystem permissions. This enumeration supports a bitwise combination of its member values.</summary>
public enum UnixFileMode {

  /// <summary>No permissions.</summary>
  None,

  /// <summary>Execute permission for others.</summary>
  OtherExecute,

  /// <summary>Write permission for others.</summary>
  OtherWrite,

  /// <summary>Read permission for others.</summary>
  OtherRead,

  /// <summary>Execute permission for group.</summary>
  GroupExecute,

  /// <summary>Write permission for group.</summary>
  GroupWrite,

  /// <summary>Read permission for group.</summary>
  GroupRead,

  /// <summary>Execute permission for owner.</summary>
  UserExecute,

  /// <summary>Write permission for owner.</summary>
  UserWrite,

  /// <summary>Read permission for owner.</summary>
  UserRead,

  /// <summary>Sticky bit permission.</summary>
  StickyBit,

  /// <summary>Set group permission.</summary>
  SetGroup,

  /// <summary>Set user permission.</summary>
  SetUser,
}
