using System.Timers;

/// <summary>Represents the method that will handle the `System.Timers.Timer.Elapsed` event of a `System.Timers.Timer`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An `System.Timers.ElapsedEventArgs` object that contains the event data.</param>
public class ElapsedEventHandler : MulticastDelegate {

  /// <summary>Call `new ElapsedEventHandler(object, method)`.</summary>
  public ElapsedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, ElapsedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, ElapsedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
