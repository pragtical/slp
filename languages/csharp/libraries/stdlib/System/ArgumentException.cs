using System;

/// <summary>The exception that is thrown when one of the arguments provided to a method is not valid.</summary>
public class ArgumentException : SystemException {

  /// <summary>Gets the error message and the parameter name, or only the error message if no parameter name is set.</summary>
  /// <returns>A text string describing the details of the exception. The value of this property takes one of two forms: ``` Condition`` Value```` The `System.ArgumentException.ParamName` is a null reference (`Nothing` in Visual Basic) or of zero length.`` The `System.ArgumentException.Message` string passed to the constructor.```` The `System.ArgumentException.ParamName` is not null and has a length greater than zero.`` The `System.ArgumentException.Message` string appended with the name of the invalid parameter.```</returns>
  public string Message { get; }

  /// <summary>Gets the name of the parameter that causes this exception.</summary>
  /// <returns>The parameter name.</returns>
  public string ParamName { get; }

  /// <summary>Initializes a new instance of the `System.ArgumentException` class.</summary>
  public ArgumentException();

  /// <summary>Initializes a new instance of the `System.ArgumentException` class with a specified error message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public ArgumentException(string message);

  /// <summary>Initializes a new instance of the `System.ArgumentException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public ArgumentException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.ArgumentException` class with a specified error message and the name of the parameter that causes this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="paramName">The name of the parameter that caused the current exception.</param>
  public ArgumentException(string message, string paramName);

  /// <summary>Initializes a new instance of the `System.ArgumentException` class with a specified error message, the parameter name, and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="paramName">The name of the parameter that caused the current exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not a null reference, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public ArgumentException(string message, string paramName, Exception innerException);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the parameter name and additional exception information.</summary>
  /// <param name="info">The object that holds the serialized object data.</param>
  /// <param name="context">The contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` object is a null reference (`Nothing` in Visual Basic).</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Throws an exception if `argument` is `null` or empty.</summary>
  /// <param name="argument">The string argument to validate as non-`null` and non-empty.</param>
  /// <param name="paramName">The name of the parameter with which `argument` corresponds.</param>
  /// <exception cref="T:System.ArgumentNullException">`argument` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`argument` is empty.</exception>
  public static void ThrowIfNullOrEmpty(string argument, string paramName = default);

  /// <summary>Throws an exception if `argument` is `null`, empty, or consists only of white-space characters.</summary>
  /// <param name="argument">The string argument to validate.</param>
  /// <param name="paramName">The name of the parameter with which `argument` corresponds.</param>
  /// <exception cref="T:System.ArgumentNullException">`argument` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`argument` is empty or consists only of white-space characters.</exception>
  public static void ThrowIfNullOrWhiteSpace(string argument, string paramName = default);
}
