using System.Reflection.Emit;

/// <summary>Represents a local variable within a method or constructor.</summary>
public class LocalBuilder : LocalVariableInfo {

  /// <summary>Gets a value indicating whether the object referred to by the local variable is pinned in memory.</summary>
  /// <returns>`true` if the object referred to by the local variable is pinned in memory; otherwise, `false`.</returns>
  public bool IsPinned { get; }

  /// <summary>Gets the zero-based index of the local variable within the method body.</summary>
  /// <returns>An integer value that represents the order of declaration of the local variable within the method body.</returns>
  public int LocalIndex { get; }

  /// <summary>Gets the type of the local variable.</summary>
  /// <returns>The `System.Type` of the local variable.</returns>
  public Type LocalType { get; }

  /// <summary>Sets the name of this local variable.</summary>
  /// <param name="name">The name of the local variable.</param>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been created with `System.Reflection.Emit.TypeBuilder.CreateType`. -or- There is no symbolic writer defined for the containing module.</exception>
  /// <exception cref="T:System.NotSupportedException">This local is defined in a dynamic method, rather than in a method of a dynamic type.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `name` is `null`.</exception>
  public void SetLocalSymInfo(string name);
}
