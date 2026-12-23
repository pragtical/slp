using System.ComponentModel;

/// <summary>Specifies whether the property this attribute is bound to is read-only or read/write. This class cannot be inherited.</summary>
public class ReadOnlyAttribute : Attribute {

  /// <summary>Specifies the default value for the `System.ComponentModel.ReadOnlyAttribute`, which is `System.ComponentModel.ReadOnlyAttribute.No` (that is, the property this attribute is bound to is read/write). This `static` field is read-only.</summary>
  public static ReadOnlyAttribute Default;

  /// <summary>Specifies that the property this attribute is bound to is read/write and can be modified. This `static` field is read-only.</summary>
  public static ReadOnlyAttribute No;

  /// <summary>Specifies that the property this attribute is bound to is read-only and cannot be modified in the server explorer. This `static` field is read-only.</summary>
  public static ReadOnlyAttribute Yes;

  /// <summary>Gets a value indicating whether the property this attribute is bound to is read-only.</summary>
  /// <returns>`true` if the property this attribute is bound to is read-only; `false` if the property is read/write.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ReadOnlyAttribute` class.</summary>
  /// <param name="isReadOnly">`true` to show that the property this attribute is bound to is read-only; `false` to show that the property is read/write.</param>
  public ReadOnlyAttribute(bool isReadOnly);

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="value">Another object to compare to.</param>
  /// <returns>`true` if `value` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object value);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.ReadOnlyAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Determines if this attribute is the default.</summary>
  /// <returns>`true` if the attribute is the default value for this attribute class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
