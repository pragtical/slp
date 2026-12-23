using System.ComponentModel;

/// <summary>Provides data for the MethodName`Completed` event.</summary>
public class AsyncCompletedEventArgs : EventArgs {

  /// <summary>Gets a value indicating whether an asynchronous operation has been canceled.</summary>
  /// <returns>`true` if the background operation has been canceled; otherwise `false`. The default is `false`.</returns>
  public bool Cancelled { get; }

  /// <summary>Gets a value indicating which error occurred during an asynchronous operation.</summary>
  /// <returns>An `System.Exception` instance, if an error occurred during an asynchronous operation; otherwise `null`.</returns>
  public Exception Error { get; }

  /// <summary>Gets the unique identifier for the asynchronous task.</summary>
  /// <returns>An object reference that uniquely identifies the asynchronous task; otherwise, `null` if no value has been set.</returns>
  public object UserState { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.AsyncCompletedEventArgs` class.</summary>
  /// <param name="error">Any error that occurred during the asynchronous operation.</param>
  /// <param name="cancelled">A value indicating whether the asynchronous operation was canceled.</param>
  /// <param name="userState">The optional user-supplied state object passed to the `System.ComponentModel.BackgroundWorker.RunWorkerAsync(System.Object)` method.</param>
  public AsyncCompletedEventArgs(Exception error, bool cancelled, object userState);
}
