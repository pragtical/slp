using System.ComponentModel.DataAnnotations;

/// <summary>Specifies a list of values that should be allowed in a property.</summary>
public class AllowedValuesAttribute : ValidationAttribute {

  /// <summary>Gets the list of values allowed by this attribute.</summary>
  public object[] Values { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.AllowedValuesAttribute` class.</summary>
  /// <param name="values">A list of values that the validated value should be equal to.</param>
  public AllowedValuesAttribute(params object[] values);

  /// <summary>Determines whether a specified object is valid. (Overrides `System.ComponentModel.DataAnnotations.ValidationAttribute.IsValid(System.Object)`)</summary>
  /// <param name="value">The object to validate.</param>
  /// <returns>`true` if any of the `System.ComponentModel.DataAnnotations.AllowedValuesAttribute.Values` are equal to `value`, otherwise `false`</returns>
  public bool IsValid(object value);
}
