using System;

/// <summary>The exception that is thrown when a floating-point value is positive infinity, negative infinity, or Not-a-Number (NaN).</summary>
public class NotFiniteNumberException : ArithmeticException {

  /// <summary>Gets the invalid number that is a positive infinity, a negative infinity, or Not-a-Number (NaN).</summary>
  /// <returns>The invalid number.</returns>
  public double OffendingNumber { get; }

  /// <summary>Initializes a new instance of the `System.NotFiniteNumberException` class.</summary>
  public NotFiniteNumberException();

  /// <summary>Initializes a new instance of the `System.NotFiniteNumberException` class with the invalid number.</summary>
  /// <param name="offendingNumber">The value of the argument that caused the exception.</param>
  public NotFiniteNumberException(double offendingNumber);

  /// <summary>Initializes a new instance of the `System.NotFiniteNumberException` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public NotFiniteNumberException(string message);

  /// <summary>Initializes a new instance of the `System.NotFiniteNumberException` class with a specified error message and the invalid number.</summary>
  /// <param name="message">The message that describes the error.</param>
  /// <param name="offendingNumber">The value of the argument that caused the exception.</param>
  public NotFiniteNumberException(string message, double offendingNumber);

  /// <summary>Initializes a new instance of the `System.NotFiniteNumberException` class with a specified error message, the invalid number, and a reference to the inner exception that is root cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="offendingNumber">The value of the argument that caused the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public NotFiniteNumberException(string message, double offendingNumber, Exception innerException);

  /// <summary>Initializes a new instance of the `System.NotFiniteNumberException` class with a specified error message and a reference to the inner exception that is root cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference (`Nothing` in Visual Basic), the current exception is raised in a `catch` block that handles the inner exception.</param>
  public NotFiniteNumberException(string message, Exception innerException);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the invalid number and additional exception information.</summary>
  /// <param name="info">The object that holds the serialized object data.</param>
  /// <param name="context">The contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` object is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);
}
