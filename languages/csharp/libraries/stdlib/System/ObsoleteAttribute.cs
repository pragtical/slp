using System;

/// <summary>Marks program elements that are no longer in use.</summary>
public class ObsoleteAttribute : Attribute {

  /// <summary>Gets or sets the ID that the compiler will use when reporting a use of the API.</summary>
  /// <returns>The unique diagnostic ID.</returns>
  public string DiagnosticId { get; set; }

  /// <summary>Gets a value that indicates whether the compiler will treat usage of the obsolete program element as an error.</summary>
  /// <returns>`true` if the obsolete element usage is considered an error; otherwise, `false`. The default is `false`.</returns>
  public bool IsError { get; }

  /// <summary>Gets the workaround message.</summary>
  /// <returns>The workaround text string.</returns>
  public string Message { get; }

  /// <summary>Gets or sets the URL for corresponding documentation. The API accepts a format string instead of an actual URL, creating a generic URL that includes the diagnostic ID.</summary>
  /// <returns>The format string that represents a URL to corresponding documentation.</returns>
  public string UrlFormat { get; set; }

  /// <summary>Initializes a new instance of the `System.ObsoleteAttribute` class with default properties.</summary>
  public ObsoleteAttribute();

  /// <summary>Initializes a new instance of the `System.ObsoleteAttribute` class with a specified workaround message.</summary>
  /// <param name="message">The text string that describes alternative workarounds.</param>
  public ObsoleteAttribute(string message);

  /// <summary>Initializes a new instance of the `System.ObsoleteAttribute` class with a workaround message and a Boolean value indicating whether the obsolete element usage is considered an error.</summary>
  /// <param name="message">The text string that describes alternative workarounds.</param>
  /// <param name="error">`true` if the obsolete element usage generates a compiler error; `false` if it generates a compiler warning.</param>
  public ObsoleteAttribute(string message, bool error);
}
