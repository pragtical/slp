using System.Transactions;

/// <summary>Facilitates interaction between `System.Transactions` and components that were previously written to interact with MSDTC, COM+, or `System.EnterpriseServices`. This class cannot be inherited.</summary>
public class TransactionInterop {

  /// <summary>The type of the distributed transaction processor.</summary>
  public static Guid PromoterTypeDtc;

  /// <summary>Gets an `System.Transactions.IDtcTransaction` instance that represents a `System.Transactions.Transaction`.</summary>
  /// <param name="transaction">A `System.Transactions.Transaction` instance to be marshaled.</param>
  /// <returns>An `System.Transactions.IDtcTransaction` instance that represents a `System.Transactions.Transaction`. The `System.Transactions.IDtcTransaction` instance is compatible with the unmanaged form of ITransaction used by MSDTC and with the Managed form of `System.EnterpriseServices.ITransaction` used by `System.EnterpriseServices`.</returns>
  public static IDtcTransaction GetDtcTransaction(Transaction transaction);

  /// <summary>Transforms a transaction object into an export transaction cookie.</summary>
  /// <param name="transaction">The `System.Transactions.Transaction` object to be marshaled.</param>
  /// <param name="whereabouts">An address that describes the location of the destination transaction manager. This permits two transaction managers to communicate with one another and thereby propagate a transaction from one system to the other.</param>
  /// <returns>An export transaction cookie representing the specified `System.Transactions.Transaction` object.</returns>
  public static byte[] GetExportCookie(Transaction transaction, byte[] whereabouts);

  /// <summary>Generates a `System.Transactions.Transaction` from a specified `System.Transactions.IDtcTransaction`.</summary>
  /// <param name="transactionNative">The `System.Transactions.IDtcTransaction` object to be marshaled.</param>
  /// <returns>A `System.Transactions.Transaction` instance that represents the given `System.Transactions.IDtcTransaction`.</returns>
  public static Transaction GetTransactionFromDtcTransaction(IDtcTransaction transactionNative);

  /// <summary>Generates a `System.Transactions.Transaction` from the specified an export cookie.</summary>
  /// <param name="cookie">A marshaled form of the transaction object.</param>
  /// <returns>A `System.Transactions.Transaction` from the specified export cookie.</returns>
  public static Transaction GetTransactionFromExportCookie(byte[] cookie);

  /// <summary>Generates a `System.Transactions.Transaction` instance from the specified transmitter propagation token.</summary>
  /// <param name="propagationToken">A propagation token representing a transaction.</param>
  /// <exception cref="T:System.Transactions.TransactionManagerCommunicationException">The deserialization of a transaction fails because the transaction manager cannot be contacted. This may be caused by network firewall or security settings.</exception>
  /// <returns>A `System.Transactions.Transaction` from the specified transmitter propagation token.</returns>
  public static Transaction GetTransactionFromTransmitterPropagationToken(byte[] propagationToken);

  /// <summary>Generates a propagation token for the specified `System.Transactions.Transaction`.</summary>
  /// <param name="transaction">A transaction to be marshaled into a propagation token.</param>
  /// <returns>This method, together with the `System.Transactions.TransactionInterop.GetTransactionFromTransmitterPropagationToken(System.Byte[])` method, provide functionality for Transmitter/Receiver propagation, in which the transaction is "pulled" from the remote machine when the latter is called to unmarshal the transaction. For more information on different propagation models, see `System.Transactions.TransactionInterop` class.</returns>
  public static byte[] GetTransmitterPropagationToken(Transaction transaction);

  /// <summary>Gets the Whereabouts of the distributed transaction manager that `System.Transactions` uses.</summary>
  /// <returns>The Whereabouts of the distributed transaction manager that `System.Transactions` uses.</returns>
  public static byte[] GetWhereabouts();
}
