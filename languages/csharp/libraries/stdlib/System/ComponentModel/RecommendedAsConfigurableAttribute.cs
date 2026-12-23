using System.ComponentModel;

/// <summary>Specifies that the property can be used as an application setting.</summary>
public class RecommendedAsConfigurableAttribute : Attribute {

  /// <summary>Specifies the default value for the `System.ComponentModel.RecommendedAsConfigurableAttribute`, which is `System.ComponentModel.RecommendedAsConfigurableAttribute.No`. This `static` field is read-only.</summary>
  public static RecommendedAsConfigurableAttribute Default;

  /// <summary>Specifies that a property cannot be used as an application setting. This `static` field is read-only.</summary>
  public static RecommendedAsConfigurableAttribute No;

  /// <summary>Specifies that a property can be used as an application setting. This `static` field is read-only.</summary>
  public static RecommendedAsConfigurableAttribute Yes;

  /// <summary>Gets a value indicating whether the property this attribute is bound to can be used as an application setting.</summary>
  /// <returns>`true` if the property this attribute is bound to can be used as an application setting; otherwise, `false`.</returns>
  public bool RecommendedAsConfigurable { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.RecommendedAsConfigurableAttribute` class.</summary>
  /// <param name="recommendedAsConfigurable">`true` if the property this attribute is bound to can be used as an application setting; otherwise, `false`.</param>
  public RecommendedAsConfigurableAttribute(bool recommendedAsConfigurable);

  /// <summary>Indicates whether this instance and a specified object are equal.</summary>
  /// <param name="obj">Another object to compare to.</param>
  /// <returns>`true` if `obj` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A hash code for the current `System.ComponentModel.RecommendedAsConfigurableAttribute`.</returns>
  public int GetHashCode();

  /// <summary>Indicates whether the value of this instance is the default value for the class.</summary>
  /// <returns>`true` if this instance is the default attribute for the class; otherwise, `false`.</returns>
  public bool IsDefaultAttribute();
}
