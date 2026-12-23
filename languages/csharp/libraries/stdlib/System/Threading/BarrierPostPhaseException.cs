using System.Threading;

/// <summary>The exception that is thrown when the post-phase action of a `System.Threading.Barrier` fails.</summary>
public class BarrierPostPhaseException : Exception {

  /// <summary>Initializes a new instance of the `System.Threading.BarrierPostPhaseException` class with a system-supplied message that describes the error.</summary>
  public BarrierPostPhaseException();

  /// <summary>Initializes a new instance of the `System.Threading.BarrierPostPhaseException` class with the specified inner exception.</summary>
  /// <param name="innerException">The exception that is the cause of the current exception.</param>
  public BarrierPostPhaseException(Exception innerException);

  /// <summary>Initializes a new instance of the `System.Threading.BarrierPostPhaseException` class with a specified message that describes the error.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public BarrierPostPhaseException(string message);

  /// <summary>Initializes a new instance of the `System.Threading.BarrierPostPhaseException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public BarrierPostPhaseException(string message, Exception innerException);
}
