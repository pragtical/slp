using System.ComponentModel;

/// <summary>Provides data for the MethodName`Completed` event.</summary>
public class RunWorkerCompletedEventArgs : AsyncCompletedEventArgs {

  /// <summary>Gets a value that represents the result of an asynchronous operation.</summary>
  /// <exception cref="T:System.Reflection.TargetInvocationException">`System.ComponentModel.AsyncCompletedEventArgs.Error` is not `null`. The `System.Exception.InnerException` property holds a reference to `System.ComponentModel.AsyncCompletedEventArgs.Error`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.ComponentModel.AsyncCompletedEventArgs.Cancelled` is `true`.</exception>
  /// <returns>An `System.Object` representing the result of an asynchronous operation.</returns>
  public object Result { get; }

  /// <summary>Gets a value that represents the user state.</summary>
  /// <returns>An `System.Object` representing the user state.</returns>
  public object UserState { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.RunWorkerCompletedEventArgs` class.</summary>
  /// <param name="result">The result of an asynchronous operation.</param>
  /// <param name="error">Any error that occurred during the asynchronous operation.</param>
  /// <param name="cancelled">A value indicating whether the asynchronous operation was canceled.</param>
  public RunWorkerCompletedEventArgs(object result, Exception error, bool cancelled);
}
