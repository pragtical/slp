using System.Diagnostics.Tracing;

/// <summary>Specifies how to format the value of a user-defined type and can be used to override the default formatting for a field.</summary>
public enum EventFieldFormat {

  /// <summary>Default.</summary>
  Default,

  /// <summary>String.</summary>
  String,

  /// <summary>Boolean.</summary>
  Boolean,

  /// <summary>Hexadecimal.</summary>
  Hexadecimal,

  /// <summary>XML.</summary>
  Xml,

  /// <summary>JSON.</summary>
  Json,

  /// <summary>HResult.</summary>
  HResult,
}
