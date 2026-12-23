using System.Reflection.Metadata;

/// <summary>Use `MethodDebugInformationHandle` from `System.Reflection.Metadata.MethodDebugInformationHandle`.</summary>
public struct MethodDebugInformationHandle {

  /// <summary>Access the `bool` property `MethodDebugInformationHandle.IsNil`.</summary>
  public bool IsNil { get; }

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(MethodDebugInformationHandle other);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Returns a handle to a `System.Reflection.Metadata.MethodDefinition` that corresponds to this handle.</summary>
  /// <returns>A method definition handle that corresponds to this handle.</returns>
  public MethodDefinitionHandle ToDefinitionHandle();
}
