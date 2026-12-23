using System.Runtime.InteropServices;

/// <summary>The exception thrown by the marshaler when it encounters an argument of a variant type that can not be marshaled to managed code.</summary>
public class InvalidOleVariantTypeException : SystemException {

  /// <summary>Initializes a new instance of the `InvalidOleVariantTypeException` class with default values.</summary>
  public InvalidOleVariantTypeException();

  /// <summary>Initializes a new instance of the `InvalidOleVariantTypeException` class with a specified message.</summary>
  /// <param name="message">The message that indicates the reason for the exception.</param>
  public InvalidOleVariantTypeException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.InvalidOleVariantTypeException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public InvalidOleVariantTypeException(string message, Exception inner);
}
