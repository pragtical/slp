using System.ComponentModel;

/// <summary>Specifies the filter string and filter type to use for a toolbox item.</summary>
public class ToolboxItemFilterAttribute : Attribute {

  /// <summary>Gets the filter string for the toolbox item.</summary>
  /// <returns>The filter string for the toolbox item.</returns>
  public string FilterString { get; }

  /// <summary>Gets the type of the filter.</summary>
  /// <returns>A `System.ComponentModel.ToolboxItemFilterType` that indicates the type of the filter.</returns>
  public ToolboxItemFilterType FilterType { get; }

  /// <summary>Gets the type ID for the attribute.</summary>
  /// <returns>The type ID for this attribute. All `System.ComponentModel.ToolboxItemFilterAttribute` objects with the same filter string return the same type ID.</returns>
  public object TypeId { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ToolboxItemFilterAttribute` class using the specified filter string.</summary>
  /// <param name="filterString">The filter string for the toolbox item.</param>
  public ToolboxItemFilterAttribute(string filterString);

  /// <summary>Initializes a new instance of the `System.ComponentModel.ToolboxItemFilterAttribute` class using the specified filter string and type.</summary>
  /// <param name="filterString">The filter string for the toolbox item.</param>
  /// <param name="filterType">A `System.ComponentModel.ToolboxItemFilterType` indicating the type of the filter.</param>
  public ToolboxItemFilterAttribute(string filterString, ToolboxItemFilterType filterType);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An `System.Object` to compare with this instance or a null reference (`Nothing` in Visual Basic).</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Indicates whether the specified object has a matching filter string.</summary>
  /// <param name="obj">The object to test for a matching filter string.</param>
  /// <returns>`true` if the specified object has a matching filter string; otherwise, `false`.</returns>
  public bool Match(object obj);

  /// <summary>Returns a string that represents the current object.</summary>
  /// <returns>A string that represents the current object.</returns>
  public string ToString();
}
