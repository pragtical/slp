using System.Reflection.Metadata;

/// <summary>The exception that is thrown when an attempt to write metadata exceeds a limit given by the format specification. For example, when the heap size limit is exceeded.</summary>
public class ImageFormatLimitationException : Exception {

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.ImageFormatLimitationException` class.</summary>
  public ImageFormatLimitationException();

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.ImageFormatLimitationException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for this exception.</param>
  public ImageFormatLimitationException(string message);

  /// <summary>Initializes a new instance of the `System.Reflection.Metadata.ImageFormatLimitationException` class with a specified error message and the exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for this exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or `null` if no inner exception is specified.</param>
  public ImageFormatLimitationException(string message, Exception innerException);
}
