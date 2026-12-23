using System.Reflection.Metadata;

/// <summary>Use `FieldDefinitionHandle` from `System.Reflection.Metadata.FieldDefinitionHandle`.</summary>
public struct FieldDefinitionHandle {

  /// <summary>Access the `bool` property `FieldDefinitionHandle.IsNil`.</summary>
  public bool IsNil { get; }

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(FieldDefinitionHandle other);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();
}
