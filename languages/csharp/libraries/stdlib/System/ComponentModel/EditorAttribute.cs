using System.ComponentModel;

/// <summary>Specifies the editor to use to change a property. This class cannot be inherited.</summary>
public class EditorAttribute : Attribute {

  /// <summary>Gets the name of the base class or interface serving as a lookup key for this editor.</summary>
  /// <returns>The name of the base class or interface serving as a lookup key for this editor.</returns>
  public string EditorBaseTypeName { get; }

  /// <summary>Gets the name of the editor class in the `System.Type.AssemblyQualifiedName` format.</summary>
  /// <returns>The name of the editor class in the `System.Type.AssemblyQualifiedName` format.</returns>
  public string EditorTypeName { get; }

  /// <summary>Gets a unique ID for this attribute type.</summary>
  /// <returns>A unique ID for this attribute type.</returns>
  public object TypeId { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.EditorAttribute` class with the default editor, which is no editor.</summary>
  public EditorAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.EditorAttribute` class with the type name and base type name of the editor.</summary>
  /// <param name="typeName">The fully qualified type name of the editor.</param>
  /// <param name="baseTypeName">The fully qualified type name of the base class or interface to use as a lookup key for the editor. This class must be or derive from `System.Drawing.Design.UITypeEditor`.</param>
  public EditorAttribute(string typeName, string baseTypeName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.EditorAttribute` class with the type name and the base type.</summary>
  /// <param name="typeName">The fully qualified type name of the editor.</param>
  /// <param name="baseType">The `System.Type` of the base class or interface to use as a lookup key for the editor. This class must be or derive from `System.Drawing.Design.UITypeEditor`.</param>
  public EditorAttribute(string typeName, Type baseType);

  /// <summary>Initializes a new instance of the `System.ComponentModel.EditorAttribute` class with the type and the base type.</summary>
  /// <param name="type">A `System.Type` that represents the type of the editor.</param>
  /// <param name="baseType">The `System.Type` of the base class or interface to use as a lookup key for the editor. This class must be or derive from `System.Drawing.Design.UITypeEditor`.</param>
  public EditorAttribute(Type type, Type baseType);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.EditorAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current object; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
