using System.ComponentModel.DataAnnotations;

/// <summary>Provides URL validation.</summary>
public class UrlAttribute : DataTypeAttribute {

  /// <summary>Initializes a new instance of the `System.ComponentModel.DataAnnotations.UrlAttribute` class.</summary>
  public UrlAttribute();

  /// <summary>Validates the format of the specified URL.</summary>
  /// <param name="value">The URL to validate.</param>
  /// <returns>`true` if the URL format is valid or `null`; otherwise, `false`.</returns>
  public bool IsValid(object value);
}
