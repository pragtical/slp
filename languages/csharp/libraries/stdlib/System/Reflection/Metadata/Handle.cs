using System.Reflection.Metadata;

/// <summary>Represents any metadata entity (such as a type reference, a type definition, a type specification, a method definition, or a custom attribute) or value (a string, blob, guid, or user string).</summary>
public struct Handle {

  /// <summary>Read `Handle.AssemblyDefinition` as a `AssemblyDefinitionHandle` value.</summary>
  public static AssemblyDefinitionHandle AssemblyDefinition;

  /// <summary>Read `Handle.ModuleDefinition` as a `ModuleDefinitionHandle` value.</summary>
  public static ModuleDefinitionHandle ModuleDefinition;

  /// <summary>Access the `bool` property `Handle.IsNil`.</summary>
  public bool IsNil { get; }

  /// <summary>Access the `HandleKind` property `Handle.Kind`.</summary>
  public HandleKind Kind { get; }

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current object is equal to another object of the same type.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to the `other` parameter; otherwise, `false`.</returns>
  public bool Equals(Handle other);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();
}
