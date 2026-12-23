using System.ComponentModel;

/// <summary>Indicates that the property grid should refresh when the associated property value changes. This class cannot be inherited.</summary>
public class RefreshPropertiesAttribute : Attribute {

  /// <summary>Indicates that all properties are queried again and refreshed if the property value is changed. This field is read-only.</summary>
  public static RefreshPropertiesAttribute All;

  /// <summary>Indicates that no other properties are refreshed if the property value is changed. This field is read-only.</summary>
  public static RefreshPropertiesAttribute Default;

  /// <summary>Indicates that all properties are repainted if the property value is changed. This field is read-only.</summary>
  public static RefreshPropertiesAttribute Repaint;

  /// <summary>Gets the refresh properties for the member.</summary>
  /// <returns>A `System.ComponentModel.RefreshProperties` that indicates the current refresh properties for the member.</returns>
  public RefreshProperties RefreshProperties { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.RefreshPropertiesAttribute` class.</summary>
  /// <param name="refresh">A `System.ComponentModel.RefreshProperties` value indicating the nature of the refresh.</param>
  public RefreshPropertiesAttribute(RefreshProperties refresh);

  /// <summary>Overrides the object's `erload:System.Object.Equals` method.</summary>
  /// <returns>`true` if the specified object is the same; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this object.</summary>
  /// <returns>The hash code for the object that the attribute belongs to.</returns>
  public int GetHashCode();

  /// <summary>Gets a value indicating whether the current value of the attribute is the default value for the attribute.</summary>
  /// <returns>`true` if the current value of the attribute is the default; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
