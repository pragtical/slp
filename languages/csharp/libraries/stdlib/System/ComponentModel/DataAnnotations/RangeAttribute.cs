using System.ComponentModel.DataAnnotations;

/// <summary>Specifies the numeric range constraints for the value of a data field.</summary>
public class RangeAttribute : ValidationAttribute {

  /// <summary>Gets or sets a value that determines whether any conversions of the value being validated to `System.ComponentModel.DataAnnotations.RangeAttribute.OperandType` as set by the `type` parameter of the `System.ComponentModel.DataAnnotations.RangeAttribute.#ctor(System.Type,System.String,System.String)` constructor use the invariant culture or the current culture.</summary>
  /// <returns>`true` to use the invariant culture for any conversions; `false` to use the culture that is current at the time of the validation.</returns>
  public bool ConvertValueInInvariantCulture { get; set; }

  /// <summary>Gets the maximum allowed field value.</summary>
  /// <returns>The maximum value that is allowed for the data field.</returns>
  public object Maximum { get; }

  /// <summary>Specifies whether validation should fail for values that are equal to `System.ComponentModel.DataAnnotations.RangeAttribute.Maximum`.</summary>
  public bool MaximumIsExclusive { get; set; }

  /// <summary>Gets the minimum allowed field value.</summary>
  /// <returns>The minimum value that is allowed for the data field.</returns>
  public object Minimum { get; }

  /// <summary>Specifies whether validation should fail for values that are equal to `System.ComponentModel.DataAnnotations.RangeAttribute.Minimum`.</summary>
  public bool MinimumIsExclusive { get; set; }

  /// <summary>Gets the type of the data field whose value must be validated.</summary>
  /// <returns>The type of the data field whose value must be validated.</returns>
  public Type OperandType { get; }

  /// <summary>Gets or sets a value that determines whether string values for `System.ComponentModel.DataAnnotations.RangeAttribute.Minimum` and `System.ComponentModel.DataAnnotations.RangeAttribute.Maximum` are parsed using the invariant culture rather than the current culture.</summary>
  public bool ParseLimitsInInvariantCulture { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.RangeAttribute` class by using the specified minimum and maximum values.</summary>
  /// <param name="minimum">Specifies the minimum value allowed for the data field value.</param>
  /// <param name="maximum">Specifies the maximum value allowed for the data field value.</param>
  public RangeAttribute(double minimum, double maximum);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.RangeAttribute` class by using the specified minimum and maximum values.</summary>
  /// <param name="minimum">Specifies the minimum value allowed for the data field value.</param>
  /// <param name="maximum">Specifies the maximum value allowed for the data field value.</param>
  public RangeAttribute(int minimum, int maximum);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.RangeAttribute` class by using the specified minimum and maximum values and the specific type.</summary>
  /// <param name="type">Specifies the type of the object to test.</param>
  /// <param name="minimum">Specifies the minimum value allowed for the data field value.</param>
  /// <param name="maximum">Specifies the maximum value allowed for the data field value.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  public RangeAttribute(Type type, string minimum, string maximum);

  /// <summary>Formats the error message that is displayed when range validation fails.</summary>
  /// <param name="name">The name of the field that caused the validation failure.</param>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <returns>The formatted error message.</returns>
  public string FormatErrorMessage(string name);

  /// <summary>Call `FormatMessage(format, name)` to obtain a `string` value.</summary>
  public string FormatMessage(string format, string name);

  /// <summary>Checks that the value of the data field is in the specified range.</summary>
  /// <param name="value">The data field value to validate.</param>
  /// <exception cref="T:System.ComponentModel.DataAnnotations.ValidationException">The data field value was outside the allowed range.</exception>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <returns>`true` if the specified value is in the range; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
