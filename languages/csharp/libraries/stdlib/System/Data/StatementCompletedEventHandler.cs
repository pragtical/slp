using System.Data;

/// <summary>The delegate type for the event handlers of the `System.Data.SqlClient.SqlCommand.StatementCompleted` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The data for the event.</param>
public class StatementCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new StatementCompletedEventHandler(object, method)`.</summary>
  public StatementCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, StatementCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, StatementCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
