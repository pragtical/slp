using System;

/// <summary>Represents the method that will handle the event raised by an exception that is not handled by the application domain.</summary>
/// <param name="sender">The source of the unhandled exception event.</param>
/// <param name="e">An `UnhandledExceptionEventArgs` that contains the event data.</param>
public class UnhandledExceptionEventHandler : MulticastDelegate {

  /// <summary>Call `new UnhandledExceptionEventHandler(object, method)`.</summary>
  public UnhandledExceptionEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, UnhandledExceptionEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, UnhandledExceptionEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
