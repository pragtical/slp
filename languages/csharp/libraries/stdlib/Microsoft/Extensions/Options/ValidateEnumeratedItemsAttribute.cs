using Microsoft.Extensions.Options;

/// <summary>Marks a field or property to be enumerated; each enumerated object is validated.</summary>
public class ValidateEnumeratedItemsAttribute : Attribute {

  /// <summary>Gets the type to use to validate the enumerable's objects.</summary>
  public Type Validator { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Options.ValidateEnumeratedItemsAttribute` class.</summary>
  public ValidateEnumeratedItemsAttribute();

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Options.ValidateEnumeratedItemsAttribute` class.</summary>
  /// <param name="validator">A type that implements `Microsoft.Extensions.Options.IValidateOptions` for the enumerable's type.</param>
  public ValidateEnumeratedItemsAttribute(Type validator);
}
