using System.ComponentModel;

/// <summary>Specifies the name of the category in which to group the property or event when displayed in a `System.Windows.Forms.PropertyGrid` control set to Categorized mode.</summary>
public class CategoryAttribute : Attribute {

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Action category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the action category.</returns>
  public static CategoryAttribute Action { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Appearance category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the appearance category.</returns>
  public static CategoryAttribute Appearance { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Asynchronous category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the asynchronous category.</returns>
  public static CategoryAttribute Asynchronous { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Behavior category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the behavior category.</returns>
  public static CategoryAttribute Behavior { get; }

  /// <summary>Gets the name of the category for the property or event that this attribute is applied to.</summary>
  /// <returns>The name of the category for the property or event that this attribute is applied to.</returns>
  public string Category { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Data category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the data category.</returns>
  public static CategoryAttribute Data { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Default category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the default category.</returns>
  public static CategoryAttribute Default { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Design category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the design category.</returns>
  public static CategoryAttribute Design { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the DragDrop category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the drag-and-drop category.</returns>
  public static CategoryAttribute DragDrop { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Focus category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the focus category.</returns>
  public static CategoryAttribute Focus { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Format category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the format category.</returns>
  public static CategoryAttribute Format { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Key category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the key category.</returns>
  public static CategoryAttribute Key { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Layout category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the layout category.</returns>
  public static CategoryAttribute Layout { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the Mouse category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the mouse category.</returns>
  public static CategoryAttribute Mouse { get; }

  /// <summary>Gets a `System.ComponentModel.CategoryAttribute` representing the WindowStyle category.</summary>
  /// <returns>A `System.ComponentModel.CategoryAttribute` for the window style category.</returns>
  public static CategoryAttribute WindowStyle { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.CategoryAttribute` class using the category name Default.</summary>
  public CategoryAttribute();

  /// <summary>Initializes a new instance of the `System.ComponentModel.CategoryAttribute` class using the specified category name.</summary>
  /// <param name="category">The name of the category.</param>
  public CategoryAttribute(string category);

  /// <summary>Returns whether the value of the given object is equal to the current `System.ComponentModel.CategoryAttribute`.</summary>
  /// <param name="obj">The object to test the value equality of.</param>
  /// <returns>`true` if the value of the given object is equal to that of the current; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this attribute.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Determines if this attribute is the default.</summary>
  /// <returns>`true` if the attribute is the default value for this attribute class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
