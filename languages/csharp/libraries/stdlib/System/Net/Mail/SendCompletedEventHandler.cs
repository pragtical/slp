using System.Net.Mail;

/// <summary>Represents the method that will handle the `System.Net.Mail.SmtpClient.SendCompleted` event.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">An `System.ComponentModel.AsyncCompletedEventArgs` containing event data.</param>
public class SendCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new SendCompletedEventHandler(object, method)`.</summary>
  public SendCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, AsyncCompletedEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, AsyncCompletedEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
