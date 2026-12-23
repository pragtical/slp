using System;

/// <summary>The exception that is thrown when the value of an argument is outside the allowable range of values as defined by the invoked method.</summary>
public class ArgumentOutOfRangeException : ArgumentException {

  /// <summary>Gets the argument value that causes this exception.</summary>
  /// <returns>The value of the parameter that caused the current `System.Exception`.</returns>
  public object ActualValue { get; }

  /// <summary>Gets the error message and the string representation of the invalid argument value, or only the error message if the argument value is null.</summary>
  /// <returns>The text message for this exception. The value of this property takes one of two forms, as follows. ``` Condition`` Value```` The `System.ArgumentOutOfRangeException.ActualValue` is `null`.`` The `System.ArgumentOutOfRangeException.Message` string passed to the constructor.```` The `System.ArgumentOutOfRangeException.ActualValue` is not `null`.`` The `System.ArgumentOutOfRangeException.Message` string appended with the string representation of the invalid argument value.```</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.ArgumentOutOfRangeException` class.</summary>
  public ArgumentOutOfRangeException();

  /// <summary>Initializes a new instance of the `System.ArgumentOutOfRangeException` class with the name of the parameter that causes this exception.</summary>
  /// <param name="paramName">The name of the parameter that causes this exception.</param>
  public ArgumentOutOfRangeException(string paramName);

  /// <summary>Initializes a new instance of the `System.ArgumentOutOfRangeException` class with a specified error message and the exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for this exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public ArgumentOutOfRangeException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.ArgumentOutOfRangeException` class with the parameter name, the value of the argument, and a specified error message.</summary>
  /// <param name="paramName">The name of the parameter that caused the exception.</param>
  /// <param name="actualValue">The value of the argument that causes this exception.</param>
  /// <param name="message">The message that describes the error.</param>
  public ArgumentOutOfRangeException(string paramName, object actualValue, string message);

  /// <summary>Initializes a new instance of the `System.ArgumentOutOfRangeException` class with the name of the parameter that causes this exception and a specified error message.</summary>
  /// <param name="paramName">The name of the parameter that caused the exception.</param>
  /// <param name="message">The message that describes the error.</param>
  public ArgumentOutOfRangeException(string paramName, string message);

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the invalid argument value and additional exception information.</summary>
  /// <param name="info">The object that holds the serialized object data.</param>
  /// <param name="context">An object that describes the source or destination of the serialized data.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` object is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Throws an `System.ArgumentOutOfRangeException` if `value` is equal to `other`.</summary>
  /// <param name="value">The argument to validate as not equal to `other`.</param>
  /// <param name="other">The value to compare with `value`.</param>
  /// <param name="paramName">The name of the parameter with which `value` corresponds.</param>
  public static void ThrowIfEqual<T>(T value, T other, string paramName = default);

  /// <summary>Throws an `System.ArgumentOutOfRangeException` if `value` is greater than or equal to `other`.</summary>
  /// <param name="value">The argument to validate as less than `other`.</param>
  /// <param name="other">The value to compare with `value`.</param>
  /// <param name="paramName">The name of the parameter with which `value` corresponds.</param>
  public static void ThrowIfGreaterThanOrEqual<T>(T value, T other, string paramName = default);

  /// <summary>Throws an `System.ArgumentOutOfRangeException` if `value` is greater than `other`.</summary>
  /// <param name="value">The argument to validate as less than or equal to `other`.</param>
  /// <param name="other">The value to compare with `value`.</param>
  /// <param name="paramName">The name of the parameter with which `value` corresponds.</param>
  public static void ThrowIfGreaterThan<T>(T value, T other, string paramName = default);

  /// <summary>Throws an `System.ArgumentOutOfRangeException` if `value` is less than or equal to `other`.</summary>
  /// <param name="value">The argument to validate as greater than `other`.</param>
  /// <param name="other">The value to compare with `value`.</param>
  /// <param name="paramName">The name of the parameter with which `value` corresponds.</param>
  public static void ThrowIfLessThanOrEqual<T>(T value, T other, string paramName = default);

  /// <summary>Throws an `System.ArgumentOutOfRangeException` if `value` is less than `other`.</summary>
  /// <param name="value">The argument to validate as greater than or equal to `other`.</param>
  /// <param name="other">The value to compare with `value`.</param>
  /// <param name="paramName">The name of the parameter with which `value` corresponds.</param>
  public static void ThrowIfLessThan<T>(T value, T other, string paramName = default);

  /// <summary>Throws an `System.ArgumentOutOfRangeException` if `value` is negative or zero.</summary>
  /// <param name="value">The argument to validate as non-zero and non-negative.</param>
  /// <param name="paramName">The name of the parameter with which `value` corresponds.</param>
  public static void ThrowIfNegativeOrZero<T>(T value, string paramName = default);

  /// <summary>Throws an `System.ArgumentOutOfRangeException` if `value` is negative.</summary>
  /// <param name="value">The argument to validate as non-negative.</param>
  /// <param name="paramName">The name of the parameter with which `value` corresponds.</param>
  public static void ThrowIfNegative<T>(T value, string paramName = default);

  /// <summary>Throws an `System.ArgumentOutOfRangeException` if `value` is not equal to `other`.</summary>
  /// <param name="value">The argument to validate as equal to `other`.</param>
  /// <param name="other">The value to compare with `value`.</param>
  /// <param name="paramName">The name of the parameter with which `value` corresponds.</param>
  public static void ThrowIfNotEqual<T>(T value, T other, string paramName = default);

  /// <summary>Throws an `System.ArgumentOutOfRangeException` if `value` is zero.</summary>
  /// <param name="value">The argument to validate as non-zero.</param>
  /// <param name="paramName">The name of the parameter with which `value` corresponds.</param>
  public static void ThrowIfZero<T>(T value, string paramName = default);
}
