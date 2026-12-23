using Microsoft.CSharp.RuntimeBinder;

/// <summary>Represents an error that occurs when a dynamic bind in the C# runtime binder is processed.</summary>
public class RuntimeBinderInternalCompilerException : Exception {

  /// <summary>Initializes a new instance of the `Microsoft.CSharp.RuntimeBinder.RuntimeBinderInternalCompilerException` class with a system-supplied message that describes the error.</summary>
  public RuntimeBinderInternalCompilerException();

  /// <summary>Initializes a new instance of the `Microsoft.CSharp.RuntimeBinder.RuntimeBinderInternalCompilerException` class with a specified message that describes the error.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public RuntimeBinderInternalCompilerException(string message);

  /// <summary>Initializes a new instance of the `Microsoft.CSharp.RuntimeBinder.RuntimeBinderInternalCompilerException` class that has a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerException">The exception that is the cause of the current exception, or a null reference if no inner exception is specified.</param>
  public RuntimeBinderInternalCompilerException(string message, Exception innerException);
}
