using System.Transactions;

/// <summary>Represents the method that handles the `System.Transactions.Transaction.TransactionCompleted` event of a `System.Transactions.Transaction` class.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The `System.Transactions.TransactionEventArgs` that contains the event data.</param>
public class TransactionCompletedEventHandler : MulticastDelegate {

  /// <summary>Call `new TransactionCompletedEventHandler(object, method)`.</summary>
  public TransactionCompletedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, TransactionEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, TransactionEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
