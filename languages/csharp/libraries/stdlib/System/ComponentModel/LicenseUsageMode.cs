using System.ComponentModel;

/// <summary>Specifies when the `System.ComponentModel.License` can be used.</summary>
public enum LicenseUsageMode {

  /// <summary>Used during runtime.</summary>
  Runtime,

  /// <summary>Used during design time by a visual designer or the compiler.</summary>
  Designtime,
}
