using System;

/// <summary>Represents errors that occur during application execution.</summary>
public class Exception {

  /// <summary>Gets a collection of key/value pairs that provide additional user-defined information about the exception.</summary>
  /// <returns>An object that implements the `System.Collections.IDictionary` interface and contains a collection of user-defined key/value pairs. The default is an empty collection.</returns>
  public IDictionary Data { get; }

  /// <summary>Gets or sets a link to the help file associated with this exception.</summary>
  /// <returns>The Uniform Resource Name (URN) or Uniform Resource Locator (URL).</returns>
  public string HelpLink { get; set; }

  /// <summary>Gets or sets HRESULT, a coded numerical value that is assigned to a specific exception.</summary>
  /// <returns>The HRESULT value.</returns>
  public int HResult { get; set; }

  /// <summary>Gets the `System.Exception` instance that caused the current exception.</summary>
  /// <returns>An object that describes the error that caused the current exception. The `System.Exception.InnerException` property returns the same value as was passed into the `System.Exception.#ctor(System.String,System.Exception)` constructor, or `null` if the inner exception value was not supplied to the constructor. This property is read-only.</returns>
  public Exception InnerException { get; }

  /// <summary>Gets a message that describes the current exception.</summary>
  /// <returns>The error message that explains the reason for the exception, or an empty string ("").</returns>
  public string Message { get; }

  /// <summary>Gets or sets the name of the application or the object that causes the error.</summary>
  /// <exception cref="T:System.ArgumentException">The object must be a runtime `System.Reflection` object.</exception>
  /// <returns>The name of the application or the object that causes the error.</returns>
  public string Source { get; set; }

  /// <summary>Gets a string representation of the immediate frames on the call stack.</summary>
  /// <returns>A string that describes the immediate frames of the call stack. If no stack trace is available (such as prior to stack unwinding from a `throw` statement), the value is `null`.</returns>
  public string StackTrace { get; }

  /// <summary>Gets the method that throws the current exception.</summary>
  /// <returns>The `System.Reflection.MethodBase` that threw the current exception.</returns>
  public MethodBase TargetSite { get; }

  /// <summary>Initializes a new instance of the `System.Exception` class.</summary>
  public Exception();

  /// <summary>Initializes a new instance of the `System.Exception` class with a specified error message.</summary>
  /// <param name="message">The message that describes the error.</param>
  public Exception(string message);

  /// <summary>Initializes a new instance of the `System.Exception` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference (`Nothing` in Visual Basic) if no inner exception is specified.</param>
  public Exception(string message, Exception innerException);

  /// <summary>When overridden in a derived class, returns the `System.Exception` that is the root cause of one or more subsequent exceptions.</summary>
  /// <returns>The first exception thrown in a chain of exceptions. If the `System.Exception.InnerException` property of the current exception is a null reference (`Nothing` in Visual Basic), this property returns the current exception.</returns>
  public Exception GetBaseException();

  /// <summary>When overridden in a derived class, sets the `System.Runtime.Serialization.SerializationInfo` with information about the exception.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` that holds the serialized object data about the exception being thrown.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` that contains contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` parameter is a null reference (`Nothing` in Visual Basic).</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Gets the runtime type of the current instance.</summary>
  /// <returns>A `System.Type` object that represents the exact runtime type of the current instance.</returns>
  public Type GetType();

  /// <summary>Creates and returns a string representation of the current exception.</summary>
  /// <returns>A string representation of the current exception.</returns>
  public string ToString();
}
