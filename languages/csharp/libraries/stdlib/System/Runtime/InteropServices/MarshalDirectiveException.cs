using System.Runtime.InteropServices;

/// <summary>The exception that is thrown by the marshaler when it encounters a `System.Runtime.InteropServices.MarshalAsAttribute` it does not support.</summary>
public class MarshalDirectiveException : SystemException {

  /// <summary>Initializes a new instance of the `MarshalDirectiveException` class with default properties.</summary>
  public MarshalDirectiveException();

  /// <summary>Initializes a new instance of the `MarshalDirectiveException` class with a specified error message.</summary>
  /// <param name="message">The error message that specifies the reason for the exception.</param>
  public MarshalDirectiveException(string message);

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.MarshalDirectiveException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public MarshalDirectiveException(string message, Exception inner);
}
