using System;

/// <summary>Provides options that control how a `System.Uri` is created and behaves.</summary>
public struct UriCreationOptions {

  /// <summary>Gets or sets a value that indicates whether the path and query are validated and normalized.</summary>
  /// <returns>`true` to disable path and query validation; `false` to enable it.</returns>
  public bool DangerousDisablePathAndQueryCanonicalization { get; set; }
}
