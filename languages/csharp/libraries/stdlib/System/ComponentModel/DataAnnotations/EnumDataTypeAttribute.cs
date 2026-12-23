using System.ComponentModel.DataAnnotations;

/// <summary>Enables a .NET enumeration to be mapped to a data column.</summary>
public class EnumDataTypeAttribute : DataTypeAttribute {

  /// <summary>Gets or sets the enumeration type.</summary>
  /// <returns>The enumeration type.</returns>
  public Type EnumType { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.EnumDataTypeAttribute` class.</summary>
  /// <param name="enumType">The type of the enumeration.</param>
  public EnumDataTypeAttribute(Type enumType);

  /// <summary>Checks that the value of the data field is valid.</summary>
  /// <param name="value">The data field value to validate.</param>
  /// <returns>`true` if the data field value is valid; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
