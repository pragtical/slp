using Microsoft.Win32;

/// <summary>Specifies optional behavior when retrieving name/value pairs from a registry key.</summary>
public enum RegistryValueOptions {

  /// <summary>No optional behavior is specified.</summary>
  None,

  /// <summary>A value of type `Microsoft.Win32.RegistryValueKind.ExpandString` is retrieved without expanding its embedded environment variables.</summary>
  DoNotExpandEnvironmentNames,
}
