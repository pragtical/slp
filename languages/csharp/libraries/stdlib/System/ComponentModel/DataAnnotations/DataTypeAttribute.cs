using System.ComponentModel.DataAnnotations;

/// <summary>Specifies the name of an additional type to associate with a data field.</summary>
public class DataTypeAttribute : ValidationAttribute {

  /// <summary>Gets the name of custom field template that is associated with the data field.</summary>
  /// <returns>The name of the custom field template that is associated with the data field.</returns>
  public string CustomDataType { get; }

  /// <summary>Gets the type that is associated with the data field.</summary>
  /// <returns>One of the `System.ComponentModel.DataAnnotations.DataType` values.</returns>
  public DataType DataType { get; }

  /// <summary>Gets a data-field display format.</summary>
  /// <returns>The data-field display format.</returns>
  public DisplayFormatAttribute DisplayFormat { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.DataTypeAttribute` class by using the specified type name.</summary>
  /// <param name="dataType">The name of the type to associate with the data field.</param>
  public DataTypeAttribute(DataType dataType);

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.DataTypeAttribute` class by using the specified field template name.</summary>
  /// <param name="customDataType">The name of the custom field template to associate with the data field.</param>
  /// <exception cref="T:System.ArgumentException">`customDataType` is `null` or an empty string ("").</exception>
  public DataTypeAttribute(string customDataType);

  /// <summary>Returns the name of the type that is associated with the data field.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <returns>The name of the type associated with the data field.</returns>
  public string GetDataTypeName();

  /// <summary>Checks that the value of the data field is valid.</summary>
  /// <param name="value">The data field value to validate.</param>
  /// <exception cref="T:System.InvalidOperationException">The current attribute is ill-formed.</exception>
  /// <returns>`true` always.</returns>
  public bool IsValid(object value);
}
