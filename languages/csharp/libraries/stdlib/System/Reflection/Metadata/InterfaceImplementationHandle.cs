using System.Reflection.Metadata;

/// <summary>Use `InterfaceImplementationHandle` from `System.Reflection.Metadata.InterfaceImplementationHandle`.</summary>
public struct InterfaceImplementationHandle {

  /// <summary>Access the `bool` property `InterfaceImplementationHandle.IsNil`.</summary>
  public bool IsNil { get; }

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(InterfaceImplementationHandle other);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();
}
