using System.IO.IsolatedStorage;

/// <summary>Enumerates the levels of isolated storage scope that are supported by `System.IO.IsolatedStorage.IsolatedStorage`.</summary>
public enum IsolatedStorageScope {

  /// <summary>No isolated storage usage.</summary>
  None,

  /// <summary>Isolated storage scoped by user identity.</summary>
  User,

  /// <summary>Isolated storage scoped to the application domain identity.</summary>
  Domain,

  /// <summary>Isolated storage scoped to the identity of the assembly.</summary>
  Assembly,

  /// <summary>The isolated store can be placed in a location on the file system that might roam (if roaming user data is enabled on the underlying operating system).</summary>
  Roaming,

  /// <summary>Isolated storage scoped to the machine.</summary>
  Machine,

  /// <summary>Isolated storage scoped to the application.</summary>
  Application,
}
