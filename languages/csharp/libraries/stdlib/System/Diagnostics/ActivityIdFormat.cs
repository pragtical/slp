using System.Diagnostics;

/// <summary>Specifies the format of the `System.Diagnostics.Activity.Id` property.</summary>
public enum ActivityIdFormat {

  /// <summary>An unknown format.</summary>
  Unknown,

  /// <summary>The hierarchical format.</summary>
  Hierarchical,

  /// <summary>The W3C format.</summary>
  W3C,
}
