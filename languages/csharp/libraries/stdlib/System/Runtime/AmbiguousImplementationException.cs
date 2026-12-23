using System.Runtime;

/// <summary>The exception that is thrown when there are multiple incompatible interface methods overriding another method.</summary>
public class AmbiguousImplementationException : Exception {

  /// <summary>Initializes a new instance of the `System.Runtime.AmbiguousImplementationException` class.</summary>
  public AmbiguousImplementationException();

  /// <summary>Initializes a new instance of the `System.Runtime.AmbiguousImplementationException` class with a specified error message.</summary>
  /// <param name="message">The localized error message string.</param>
  public AmbiguousImplementationException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.AmbiguousImplementationException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">A string that describes the error.</param>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public AmbiguousImplementationException(string message, Exception innerException);
}
