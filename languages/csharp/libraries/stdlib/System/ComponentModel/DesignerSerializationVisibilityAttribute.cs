using System.ComponentModel;

/// <summary>Specifies the type of persistence to use when serializing a property on a component at design time.</summary>
public class DesignerSerializationVisibilityAttribute : Attribute {

  /// <summary>Specifies that a serializer should serialize the contents of the property, rather than the property itself. This field is read-only.</summary>
  public static DesignerSerializationVisibilityAttribute Content;

  /// <summary>Specifies the default value, which is `System.ComponentModel.DesignerSerializationVisibilityAttribute.Visible`, that is, a visual designer uses default rules to generate the value of a property. This `static` field is read-only.</summary>
  public static DesignerSerializationVisibilityAttribute Default;

  /// <summary>Specifies that a serializer should not serialize the value of the property. This `static` field is read-only.</summary>
  public static DesignerSerializationVisibilityAttribute Hidden;

  /// <summary>Specifies that a serializer should be allowed to serialize the value of the property. This `static` field is read-only.</summary>
  public static DesignerSerializationVisibilityAttribute Visible;

  /// <summary>Gets a value indicating the basic serialization mode a serializer should use when determining whether and how to persist the value of a property.</summary>
  /// <returns>One of the `System.ComponentModel.DesignerSerializationVisibility` values. The default is `System.ComponentModel.DesignerSerializationVisibility.Visible`.</returns>
  public DesignerSerializationVisibility Visibility { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DesignerSerializationVisibilityAttribute` class using the specified `System.ComponentModel.DesignerSerializationVisibility` value.</summary>
  /// <param name="visibility">One of the `System.ComponentModel.DesignerSerializationVisibility` values.</param>
  public DesignerSerializationVisibilityAttribute(DesignerSerializationVisibility visibility);

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">Another object to compare to.</param>
  /// <returns>`true` if `obj` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this object.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets a value indicating whether the current value of the attribute is the default value for the attribute.</summary>
  /// <returns>`true` if the attribute is set to the default value; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
