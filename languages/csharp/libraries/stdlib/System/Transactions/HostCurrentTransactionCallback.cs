using System.Transactions;

/// <summary>Provides a mechanism for the hosting environment to supply its own default notion of `System.Transactions.Transaction.Current`.</summary>
/// <returns>A `System.Transactions.Transaction` object.</returns>
public class HostCurrentTransactionCallback : MulticastDelegate {

  /// <summary>Call `new HostCurrentTransactionCallback(object, method)`.</summary>
  public HostCurrentTransactionCallback(object object, IntPtr method);

  /// <summary>Call `Invoke()` to obtain a `Transaction` value.</summary>
  public Transaction Invoke();

  /// <summary>Call `BeginInvoke(callback, object)` to obtain a `IAsyncResult` value.</summary>
  public IAsyncResult BeginInvoke(AsyncCallback callback, object object);

  /// <summary>Call `EndInvoke(result)` to obtain a `Transaction` value.</summary>
  public Transaction EndInvoke(IAsyncResult result);
}
