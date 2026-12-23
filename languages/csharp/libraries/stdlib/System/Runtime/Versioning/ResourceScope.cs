using System.Runtime.Versioning;

/// <summary>Identifies the scope of a sharable resource.</summary>
public enum ResourceScope {

  /// <summary>There is no shared state.</summary>
  None,

  /// <summary>The state is shared by objects within the machine.</summary>
  Machine,

  /// <summary>The state is shared within a process.</summary>
  Process,

  /// <summary>The state is shared by objects within an `System.AppDomain`.</summary>
  AppDomain,

  /// <summary>The state is shared by objects within a library.</summary>
  Library,

  /// <summary>The resource is visible to only the type.</summary>
  Private,

  /// <summary>The resource is visible at an assembly scope.</summary>
  Assembly,
}
