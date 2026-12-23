using System.Text.Json.Serialization.Metadata;

/// <summary>Describes the kind of contract metadata a `System.Text.Json.Serialization.Metadata.JsonTypeInfo` specifies.</summary>
public enum JsonTypeInfoKind {

  /// <summary>Type is either a simple value or uses a custom converter.</summary>
  None,

  /// <summary>Type is serialized as an object with properties.</summary>
  Object,

  /// <summary>Type is serialized as a collection with elements.</summary>
  Enumerable,

  /// <summary>Type is serialized as a dictionary with key/value pair entries.</summary>
  Dictionary,

  /// <summary>Read `JsonTypeInfoKind.Union` as a `JsonTypeInfoKind` value.</summary>
  Union,
}
