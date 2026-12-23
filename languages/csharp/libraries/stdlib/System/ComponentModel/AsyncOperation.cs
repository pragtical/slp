using System.ComponentModel;

/// <summary>Tracks the lifetime of an asynchronous operation.</summary>
public class AsyncOperation {

  /// <summary>Gets the `System.Threading.SynchronizationContext` object that was passed to the constructor.</summary>
  /// <returns>The `System.Threading.SynchronizationContext` object that was passed to the constructor.</returns>
  public SynchronizationContext SynchronizationContext { get; }

  /// <summary>Gets or sets an object used to uniquely identify an asynchronous operation.</summary>
  /// <returns>The state object passed to the asynchronous method invocation.</returns>
  public object UserSuppliedState { get; }

  /// <summary>Ends the lifetime of an asynchronous operation.</summary>
  /// <exception cref="T:System.InvalidOperationException">`System.ComponentModel.AsyncOperation.OperationCompleted` has been called previously for this task.</exception>
  public void OperationCompleted();

  /// <summary>Invokes a delegate on the thread or context appropriate for the application model.</summary>
  /// <param name="d">A `System.Threading.SendOrPostCallback` object that wraps the delegate to be called when the operation ends.</param>
  /// <param name="arg">An argument for the delegate contained in the `d` parameter.</param>
  /// <exception cref="T:System.InvalidOperationException">The `System.ComponentModel.AsyncOperation.PostOperationCompleted(System.Threading.SendOrPostCallback,System.Object)` method has been called previously for this task.</exception>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  public void Post(SendOrPostCallback d, object arg);

  /// <summary>Ends the lifetime of an asynchronous operation.</summary>
  /// <param name="d">A `System.Threading.SendOrPostCallback` object that wraps the delegate to be called when the operation ends.</param>
  /// <param name="arg">An argument for the delegate contained in the `d` parameter.</param>
  /// <exception cref="T:System.InvalidOperationException">`System.ComponentModel.AsyncOperation.OperationCompleted` has been called previously for this task.</exception>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  public void PostOperationCompleted(SendOrPostCallback d, object arg);
}
