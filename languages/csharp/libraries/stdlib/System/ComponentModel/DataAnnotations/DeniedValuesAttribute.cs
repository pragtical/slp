using System.ComponentModel.DataAnnotations;

/// <summary>Specifies a list of values that should not be allowed in a property.</summary>
public class DeniedValuesAttribute : ValidationAttribute {

  /// <summary>Gets the list of values denied by this attribute.</summary>
  public object[] Values { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.DeniedValuesAttribute` class.</summary>
  /// <param name="values">A list of values that the validated value should not be equal to.</param>
  public DeniedValuesAttribute(params object[] values);

  /// <summary>Determines whether a specified object is valid. (Overrides `System.ComponentModel.DataAnnotations.ValidationAttribute.IsValid(System.Object)`)</summary>
  /// <param name="value">The object to validate.</param>
  /// <returns>`true` if none of the `System.ComponentModel.DataAnnotations.DeniedValuesAttribute.Values` are equal to `value`, otherwise `false`.</returns>
  public bool IsValid(object value);
}
