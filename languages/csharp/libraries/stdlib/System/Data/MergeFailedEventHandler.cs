using System.Data;

/// <summary>Represents the method that will handle the `System.Data.DataSet.MergeFailed` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The data for the event.</param>
public class MergeFailedEventHandler : MulticastDelegate {

  /// <summary>Call `new MergeFailedEventHandler(object, method)`.</summary>
  public MergeFailedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, MergeFailedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, MergeFailedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
