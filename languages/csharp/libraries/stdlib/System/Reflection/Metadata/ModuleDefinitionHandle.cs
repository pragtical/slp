using System.Reflection.Metadata;

/// <summary>Use `ModuleDefinitionHandle` from `System.Reflection.Metadata.ModuleDefinitionHandle`.</summary>
public struct ModuleDefinitionHandle {

  /// <summary>Access the `bool` property `ModuleDefinitionHandle.IsNil`.</summary>
  public bool IsNil { get; }

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(ModuleDefinitionHandle other);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();
}
