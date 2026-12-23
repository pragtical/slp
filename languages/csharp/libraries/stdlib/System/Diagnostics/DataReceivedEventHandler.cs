using System.Diagnostics;

/// <summary>Represents the method that will handle the `System.Diagnostics.Process.OutputDataReceived` event or `System.Diagnostics.Process.ErrorDataReceived` event of a `System.Diagnostics.Process`.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">A `System.Diagnostics.DataReceivedEventArgs` that contains the event data.</param>
public class DataReceivedEventHandler : MulticastDelegate {

  /// <summary>Call `new DataReceivedEventHandler(object, method)`.</summary>
  public DataReceivedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, DataReceivedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, DataReceivedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
