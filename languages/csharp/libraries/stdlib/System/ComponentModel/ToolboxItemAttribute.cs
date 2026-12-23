using System.ComponentModel;

/// <summary>Represents an attribute of a toolbox item.</summary>
public class ToolboxItemAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.ComponentModel.ToolboxItemAttribute` class and sets the type to the default, `System.Drawing.Design.ToolboxItem`. This field is read-only.</summary>
  public static ToolboxItemAttribute Default;

  /// <summary>Initializes a new instance of the `System.ComponentModel.ToolboxItemAttribute` class and sets the type to `null`. This field is read-only.</summary>
  public static ToolboxItemAttribute None;

  /// <summary>Gets or sets the type of the toolbox item.</summary>
  /// <exception cref="T:System.ArgumentException">The type cannot be found.</exception>
  /// <returns>The type of the toolbox item.</returns>
  public Type ToolboxItemType { get; }

  /// <summary>Gets or sets the name of the type of the current `System.Drawing.Design.ToolboxItem`.</summary>
  /// <returns>The fully qualified type name of the current toolbox item.</returns>
  public string ToolboxItemTypeName { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ToolboxItemAttribute` class and specifies whether to use default initialization values.</summary>
  /// <param name="defaultType">`true` to create a toolbox item attribute for a default type; `false` to associate no default toolbox item support for this attribute.</param>
  public ToolboxItemAttribute(bool defaultType);

  /// <summary>Initializes a new instance of the `System.ComponentModel.ToolboxItemAttribute` class using the specified name of the type.</summary>
  /// <param name="toolboxItemTypeName">The names of the type of the toolbox item and of the assembly that contains the type.</param>
  public ToolboxItemAttribute(string toolboxItemTypeName);

  /// <summary>Initializes a new instance of the `System.ComponentModel.ToolboxItemAttribute` class using the specified type of the toolbox item.</summary>
  /// <param name="toolboxItemType">The type of the toolbox item.</param>
  public ToolboxItemAttribute(Type toolboxItemType);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An `System.Object` to compare with this instance or a null reference (`Nothing` in Visual Basic).</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets a value indicating whether the current value of the attribute is the default value for the attribute.</summary>
  /// <returns>`true` if the current value of the attribute is the default; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
