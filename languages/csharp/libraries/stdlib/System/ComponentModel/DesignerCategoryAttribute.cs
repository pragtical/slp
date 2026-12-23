using System.ComponentModel;

/// <summary>Specifies that the designer for a class belongs to a certain category.</summary>
public class DesignerCategoryAttribute : Attribute {

  /// <summary>Specifies that a component marked with this category use a component designer. This field is read-only.</summary>
  public static DesignerCategoryAttribute Component;

  /// <summary>Specifies that a component marked with this category cannot use a visual designer. This `static` field is read-only.</summary>
  public static DesignerCategoryAttribute Default;

  /// <summary>Specifies that a component marked with this category use a form designer. This `static` field is read-only.</summary>
  public static DesignerCategoryAttribute Form;

  /// <summary>Specifies that a component marked with this category use a generic designer. This `static` field is read-only.</summary>
  public static DesignerCategoryAttribute Generic;

  /// <summary>Gets the name of the category.</summary>
  /// <returns>The name of the category.</returns>
  public string Category { get; }

  /// <summary>Gets a unique identifier for this attribute.</summary>
  /// <returns>An `System.Object` that is a unique identifier for the attribute.</returns>
  public object TypeId { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DesignerCategoryAttribute` class with an empty string ("").</summary>
  public DesignerCategoryAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.DesignerCategoryAttribute` class with the given category name.</summary>
  /// <param name="category">The name of the category.</param>
  public DesignerCategoryAttribute(string category);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.DesignOnlyAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Determines if this attribute is the default.</summary>
  /// <returns>`true` if the attribute is the default value for this attribute class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
