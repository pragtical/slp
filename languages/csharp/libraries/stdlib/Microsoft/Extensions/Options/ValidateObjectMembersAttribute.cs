using Microsoft.Extensions.Options;

/// <summary>Marks a field or property to be validated transitively.</summary>
public class ValidateObjectMembersAttribute : Attribute {

  /// <summary>Gets the type to use to validate a field or property.</summary>
  public Type Validator { get; }

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Options.ValidateObjectMembersAttribute` class.</summary>
  public ValidateObjectMembersAttribute();

  /// <summary>Initializes a new instance of the `Microsoft.Extensions.Options.ValidateObjectMembersAttribute` class.</summary>
  /// <param name="validator">A type that implements `Microsoft.Extensions.Options.IValidateOptions` for the field/property's type.</param>
  public ValidateObjectMembersAttribute(Type validator);
}
