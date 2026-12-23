using System.IO;

/// <summary>Changes that might occur to a file or directory.</summary>
public enum WatcherChangeTypes {

  /// <summary>The creation of a file or folder.</summary>
  Created,

  /// <summary>The deletion of a file or folder.</summary>
  Deleted,

  /// <summary>The change of a file or folder. The types of changes include: changes to size, attributes, security settings, last write, and last access time.</summary>
  Changed,

  /// <summary>The renaming of a file or folder.</summary>
  Renamed,

  /// <summary>The creation, deletion, change, or renaming of a file or folder.</summary>
  All,
}
