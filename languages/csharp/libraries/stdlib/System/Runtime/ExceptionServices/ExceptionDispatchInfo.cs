using System.Runtime.ExceptionServices;

/// <summary>Represents an exception whose state is captured at a certain point in code.</summary>
public class ExceptionDispatchInfo {

  /// <summary>Gets the exception that's represented by the current instance.</summary>
  /// <returns>The exception that's represented by the current instance.</returns>
  public Exception SourceException { get; }

  /// <summary>Creates an `System.Runtime.ExceptionServices.ExceptionDispatchInfo` object that represents the specified exception at the current point in code.</summary>
  /// <param name="source">The exception whose state is captured, and which is represented by the returned object.</param>
  /// <exception cref="T:System.ArgumentException">`source` is `null`.</exception>
  /// <returns>An object that represents the specified exception at the current point in code.</returns>
  public static ExceptionDispatchInfo Capture(Exception source);

  /// <summary>Stores the current stack trace into the specified `System.Exception` instance.</summary>
  /// <param name="source">The unthrown exception.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` argument was `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `source` argument was previously thrown or previously had a stack trace stored into it.</exception>
  /// <returns>The `source` exception instance with the stack trace included.</returns>
  public static Exception SetCurrentStackTrace(Exception source);

  /// <summary>Stores the provided stack trace into the specified `System.Exception` instance.</summary>
  /// <param name="source">The unthrown exception.</param>
  /// <param name="stackTrace">The stack trace string to persist within `source`. This is normally acquired from the `System.Exception.StackTrace` property of the remote exception instance.</param>
  /// <exception cref="T:System.ArgumentNullException">The `source` or `stackTrace` argument was `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `source` argument was previously thrown or previously had a stack trace stored into it.</exception>
  /// <returns>The `source` exception instance.</returns>
  public static Exception SetRemoteStackTrace(Exception source, string stackTrace);

  /// <summary>Throws the exception that's represented by the current `System.Runtime.ExceptionServices.ExceptionDispatchInfo` object, after restoring the state that was saved when the exception was captured.</summary>
  public void Throw();

  /// <summary>Throws the source exception, maintaining the original Watson information and augmenting rather than replacing the original stack trace.</summary>
  /// <param name="source">The exception whose state is captured, then rethrown.</param>
  public static void Throw(Exception source);
}
