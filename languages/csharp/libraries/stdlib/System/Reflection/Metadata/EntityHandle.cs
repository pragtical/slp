using System.Reflection.Metadata;

/// <summary>Represents a metadata entity (such as a type reference, type definition, type specification, method definition, or custom attribute).</summary>
public struct EntityHandle {

  /// <summary>Read `EntityHandle.AssemblyDefinition` as a `AssemblyDefinitionHandle` value.</summary>
  public static AssemblyDefinitionHandle AssemblyDefinition;

  /// <summary>Read `EntityHandle.ModuleDefinition` as a `ModuleDefinitionHandle` value.</summary>
  public static ModuleDefinitionHandle ModuleDefinition;

  /// <summary>Access the `bool` property `EntityHandle.IsNil`.</summary>
  public bool IsNil { get; }

  /// <summary>Access the `HandleKind` property `EntityHandle.Kind`.</summary>
  public HandleKind Kind { get; }

  /// <summary>Returns a value that indicates whether the current instance and the specified object are equal.</summary>
  /// <param name="obj">The object to compare with the current instance.</param>
  /// <returns>`true` if `obj` is an `System.Reflection.Metadata.EntityHandle` and is equal to the current instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a value that indicates whether the current instance and the specified `System.Reflection.Metadata.EntityHandle` are equal.</summary>
  /// <param name="other">The value to compare with the current instance.</param>
  /// <returns>`true` if the current instance and `other` are equal; otherwise, `false`.</returns>
  public bool Equals(EntityHandle other);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>The hash code for this instance.</returns>
  public int GetHashCode();
}
