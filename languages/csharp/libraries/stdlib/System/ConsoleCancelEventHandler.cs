using System;

/// <summary>Represents the method that will handle the `System.Console.CancelKeyPress` event of a `System.Console`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.ConsoleCancelEventArgs` object that contains the event data.</param>
public class ConsoleCancelEventHandler : MulticastDelegate {

  /// <summary>Call `new ConsoleCancelEventHandler(object, method)`.</summary>
  public ConsoleCancelEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ConsoleCancelEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ConsoleCancelEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
