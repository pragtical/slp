using System;

/// <summary>Represents one or more errors that occur during application execution.</summary>
public class AggregateException : Exception {

  /// <summary>Gets a read-only collection of the `System.Exception` instances that caused the current exception.</summary>
  /// <returns>A read-only collection of the `System.Exception` instances that caused the current exception.</returns>
  public ReadOnlyCollection<Exception> InnerExceptions { get; }

  /// <summary>Gets a message that describes the exception.</summary>
  /// <returns>The message that describes the exception.</returns>
  public string Message { get; }

  /// <summary>Initializes a new instance of the `System.AggregateException` class with a system-supplied message that describes the error.</summary>
  public AggregateException();

  /// <summary>Initializes a new instance of the `System.AggregateException` class with references to the inner exceptions that are the cause of this exception.</summary>
  /// <param name="innerExceptions">The exceptions that are the cause of the current exception.</param>
  /// <exception cref="T:System.ArgumentNullException">The `innerExceptions` argument is null.</exception>
  /// <exception cref="T:System.ArgumentException">An element of `innerExceptions` is null.</exception>
  public AggregateException(IEnumerable<Exception> innerExceptions);

  /// <summary>Initializes a new instance of the `System.AggregateException` class with references to the inner exceptions that are the cause of this exception.</summary>
  /// <param name="innerExceptions">The exceptions that are the cause of the current exception.</param>
  /// <exception cref="T:System.ArgumentNullException">The `innerExceptions` argument is null.</exception>
  /// <exception cref="T:System.ArgumentException">An element of `innerExceptions` is null.</exception>
  public AggregateException(params Exception[] innerExceptions);

  /// <summary>Initializes a new instance of the `System.AggregateException` class with a specified message that describes the error.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  public AggregateException(string message);

  /// <summary>Initializes a new instance of the `System.AggregateException` class with a specified error message and references to the inner exceptions that are the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerExceptions">The exceptions that are the cause of the current exception.</param>
  /// <exception cref="T:System.ArgumentNullException">The `innerExceptions` argument is null.</exception>
  /// <exception cref="T:System.ArgumentException">An element of `innerExceptions` is null.</exception>
  public AggregateException(string message, IEnumerable<Exception> innerExceptions);

  /// <summary>Initializes a new instance of the `System.AggregateException` class with a specified error message and a reference to the inner exception that is the cause of this exception.</summary>
  /// <param name="message">The message that describes the exception. The caller of this constructor is required to ensure that this string has been localized for the current system culture.</param>
  /// <param name="innerException">The exception that is the cause of the current exception. If the `innerException` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  /// <exception cref="T:System.ArgumentNullException">The `innerException` argument is null.</exception>
  public AggregateException(string message, Exception innerException);

  /// <summary>Initializes a new instance of the `System.AggregateException` class with a specified error message and references to the inner exceptions that are the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="innerExceptions">The exceptions that are the cause of the current exception.</param>
  /// <exception cref="T:System.ArgumentNullException">The `innerExceptions` argument is null.</exception>
  /// <exception cref="T:System.ArgumentException">An element of `innerExceptions` is null.</exception>
  public AggregateException(string message, params Exception[] innerExceptions);

  /// <summary>Flattens an `System.AggregateException` instances into a single, new instance.</summary>
  /// <returns>A new, flattened `System.AggregateException`.</returns>
  public AggregateException Flatten();

  /// <summary>Returns the `System.Exception` that is the root cause of this exception. This exception is either the root exception or the first `System.AggregateException` that contains either multiple inner exceptions or no inner exceptions at all.</summary>
  /// <returns>The `System.Exception` that is the root cause of this exception.</returns>
  public Exception GetBaseException();

  /// <summary>Initializes a new instance of the `System.AggregateException` class with serialized data.</summary>
  /// <param name="info">The object that holds the serialized object data.</param>
  /// <param name="context">The contextual information about the source or destination.</param>
  /// <exception cref="T:System.ArgumentNullException">The `info` argument is null.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Invokes a handler on each `System.Exception` contained by this `System.AggregateException`.</summary>
  /// <param name="predicate">The predicate to execute for each exception. The predicate accepts as an argument the `System.Exception` to be processed and returns a Boolean to indicate whether the exception was handled.</param>
  /// <exception cref="T:System.ArgumentNullException">The `predicate` argument is null.</exception>
  /// <exception cref="T:System.AggregateException">An exception contained by this `System.AggregateException` was not handled.</exception>
  public void Handle(Func<Exception,bool> predicate);

  /// <summary>Creates and returns a string representation of the current `System.AggregateException`.</summary>
  /// <returns>A string representation of the current exception.</returns>
  public string ToString();
}
