using System.Diagnostics.CodeAnalysis;

/// <summary>Indicates that an API is experimental and it may change in the future.</summary>
public class ExperimentalAttribute : Attribute {

  /// <summary>Gets the ID that the compiler will use when reporting a use of the API the attribute applies to.</summary>
  /// <returns>The unique diagnostic ID.</returns>
  public string DiagnosticId { get; }

  /// <summary>Gets or sets an optional message associated with the experimental attribute.</summary>
  /// <returns>The message that provides additional information about the experimental feature.</returns>
  public string Message { get; set; }

  /// <summary>Gets or sets the URL for corresponding documentation. The API accepts a format string instead of an actual URL, creating a generic URL that includes the diagnostic ID.</summary>
  /// <returns>The format string that represents a URL to corresponding documentation.</returns>
  public string UrlFormat { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.ExperimentalAttribute` class, specifying the ID that the compiler will use when reporting a use of the API the attribute applies to.</summary>
  /// <param name="diagnosticId">The ID that the compiler will use when reporting a use of the API the attribute applies to.</param>
  public ExperimentalAttribute(string diagnosticId);
}
