using System.ComponentModel.DataAnnotations;

/// <summary>Validates file name extensions.</summary>
public class FileExtensionsAttribute : DataTypeAttribute {

  /// <summary>Gets or sets the file name extensions.</summary>
  /// <returns>The file name extensions, or the default file extensions (".png", ".jpg", ".jpeg", and ".gif") if the property is not set.</returns>
  public string Extensions { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.FileExtensionsAttribute` class.</summary>
  public FileExtensionsAttribute();

  /// <summary>Applies formatting to an error message, based on the data field where the error occurred.</summary>
  /// <param name="name">The name of the field that caused the validation failure.</param>
  /// <returns>The formatted error message.</returns>
  public string FormatErrorMessage(string name);

  /// <summary>Call `FormatMessage(format, name)` to obtain a `string` value.</summary>
  public string FormatMessage(string format, string name);

  /// <summary>Checks that the specified file name extension or extensions is valid.</summary>
  /// <param name="value">A comma delimited list of valid file extensions.</param>
  /// <returns>`true` if the file name extension is valid; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
