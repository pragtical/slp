using System.Transactions;

/// <summary>Represents the method that will handle the `System.Transactions.TransactionManager.DistributedTransactionStarted` event of a `System.Transactions.TransactionManager` class.</summary>
/// <param name="sender">The source of the event.</param>
/// <param name="e">The `System.Transactions.TransactionEventArgs` that contains the transaction from which transaction information can be retrieved.</param>
public class TransactionStartedEventHandler : MulticastDelegate {

  /// <summary>Call `new TransactionStartedEventHandler(object, method)`.</summary>
  public TransactionStartedEventHandler(object object, IntPtr method);

  /// <summary>Call `Invoke(sender, e)`.</summary>
  public void Invoke(object sender, TransactionEventArgs e);

  /// <summary>Call `BeginInvoke(sender, e, callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(object sender, TransactionEventArgs e, AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)`.</summary>
  public void EndInvoke(IAsyncResult result);
}
