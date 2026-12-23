using System;

/// <summary>The exception that is thrown when an invalid Uniform Resource Identifier (URI) is detected.</summary>
public class UriFormatException : FormatException {

  /// <summary>Initializes a new instance of the `System.UriFormatException` class.</summary>
  public UriFormatException();

  /// <summary>Initializes a new instance of the `System.UriFormatException` class with the specified message.</summary>
  /// <param name="textString">The error message string.</param>
  public UriFormatException(string textString);

  /// <summary>Initializes a new instance of the `System.UriFormatException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="textString">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="e">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public UriFormatException(string textString, Exception e);
}
