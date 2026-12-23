using System;

/// <summary>The exception that is thrown when a null reference (`Nothing` in Visual Basic) is passed to a method that does not accept it as a valid argument.</summary>
public class ArgumentNullException : ArgumentException {

  /// <summary>Initializes a new instance of the `System.ArgumentNullException` class.</summary>
  public ArgumentNullException();

  /// <summary>Initializes a new instance of the `System.ArgumentNullException` class with the name of the parameter that causes this exception.</summary>
  /// <param name="paramName">The name of the parameter that caused the exception.</param>
  public ArgumentNullException(string paramName);

  /// <summary>Initializes a new instance of the `System.ArgumentNullException` class with a specified error message and the exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for this exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public ArgumentNullException(string message, Exception innerException);

  /// <summary>Initializes an instance of the `System.ArgumentNullException` class with a specified error message and the name of the parameter that causes this exception.</summary>
  /// <param name="paramName">The name of the parameter that caused the exception.</param>
  /// <param name="message">A message that describes the error.</param>
  public ArgumentNullException(string paramName, string message);

  /// <summary>Throws an `System.ArgumentNullException` if `argument` is `null`.</summary>
  /// <param name="argument">The reference type argument to validate as non-null.</param>
  /// <param name="paramName">The name of the parameter with which `argument` corresponds. If you omit this parameter, the name of `argument` is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`argument` is `null`.</exception>
  public static void ThrowIfNull(object argument, string paramName = default);

  /// <summary>Throws an `System.ArgumentNullException` if `argument` is `null`.</summary>
  /// <param name="argument">The pointer argument to validate as non-null.</param>
  /// <param name="paramName">The name of the parameter with which `argument` corresponds.</param>
  public static void ThrowIfNull(void* argument, string paramName = default);
}
