using System.Text.Json.Serialization;

/// <summary>Use `JsonTypeClassifierKind` from `System.Text.Json.Serialization.JsonTypeClassifierKind`.</summary>
public enum JsonTypeClassifierKind {

  /// <summary>Read `JsonTypeClassifierKind.None` as a `JsonTypeClassifierKind` value.</summary>
  None,

  /// <summary>Read `JsonTypeClassifierKind.Union` as a `JsonTypeClassifierKind` value.</summary>
  Union,

  /// <summary>Read `JsonTypeClassifierKind.PolymorphicType` as a `JsonTypeClassifierKind` value.</summary>
  PolymorphicType,
}
