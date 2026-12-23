using System.ComponentModel;

/// <summary>Specifies whether a property can only be set at design time.</summary>
public class DesignOnlyAttribute : Attribute {

  /// <summary>Specifies the default value for the `System.ComponentModel.DesignOnlyAttribute`, which is `System.ComponentModel.DesignOnlyAttribute.No`. This `static` field is read-only.</summary>
  public static DesignOnlyAttribute Default;

  /// <summary>Specifies that a property can be set at design time or at run time. This `static` field is read-only.</summary>
  public static DesignOnlyAttribute No;

  /// <summary>Specifies that a property can be set only at design time. This `static` field is read-only.</summary>
  public static DesignOnlyAttribute Yes;

  /// <summary>Gets a value indicating whether a property can be set only at design time.</summary>
  /// <returns>`true` if a property can be set only at design time; otherwise, `false`.</returns>
  public bool IsDesignOnly { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DesignOnlyAttribute` class.</summary>
  /// <param name="isDesignOnly">`true` if a property can be set only at design time; `false` if the property can be set at design time and at run time.</param>
  public DesignOnlyAttribute(bool isDesignOnly);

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
