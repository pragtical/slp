using System.IO;

/// <summary>Specifies changes to watch for in a file or folder.</summary>
public enum NotifyFilters {

  /// <summary>The name of the file.</summary>
  FileName,

  /// <summary>The name of the directory.</summary>
  DirectoryName,

  /// <summary>The attributes of the file or folder.</summary>
  Attributes,

  /// <summary>The size of the file or folder.</summary>
  Size,

  /// <summary>The date the file or folder last had anything written to it.</summary>
  LastWrite,

  /// <summary>The date the file or folder was last opened.</summary>
  LastAccess,

  /// <summary>The time the file or folder was created.</summary>
  CreationTime,

  /// <summary>The security settings of the file or folder.</summary>
  Security,
}
