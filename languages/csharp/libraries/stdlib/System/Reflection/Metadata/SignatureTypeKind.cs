using System.Reflection.Metadata;

/// <summary>Indicates the type definition of the signature.</summary>
public enum SignatureTypeKind {

  /// <summary>It isn't known in the current context if the type reference or definition is a class or value type.</summary>
  Unknown,

  /// <summary>The type definition or reference refers to a value type.</summary>
  ValueType,

  /// <summary>The type definition or reference refers to a class.</summary>
  Class,
}
