using System.Text.Json.Serialization;

/// <summary>The `System.Text.Json.Serialization.ReferenceHandler` to be used at run time.</summary>
public enum JsonKnownReferenceHandler {

  /// <summary>Specifies that circular references should throw exceptions.</summary>
  Unspecified,

  /// <summary>Specifies that the built-in `System.Text.Json.Serialization.ReferenceHandler.Preserve` be used to handle references.</summary>
  Preserve,

  /// <summary>Specifies that the built-in `System.Text.Json.Serialization.ReferenceHandler.IgnoreCycles` be used to ignore cyclic references.</summary>
  IgnoreCycles,
}
