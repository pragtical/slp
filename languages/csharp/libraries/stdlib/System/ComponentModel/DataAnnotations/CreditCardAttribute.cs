using System.ComponentModel.DataAnnotations;

/// <summary>Specifies that a data field value is a credit card number.</summary>
public class CreditCardAttribute : DataTypeAttribute {

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.CreditCardAttribute` class.</summary>
  public CreditCardAttribute();

  /// <summary>Determines whether the specified credit card number is valid.</summary>
  /// <param name="value">The value to validate.</param>
  /// <returns>`true` if the credit card number is valid; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
