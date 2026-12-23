using System.Transactions;

/// <summary>Describes a DTC transaction.</summary>
public interface IDtcTransaction {

  /// <summary>Aborts a transaction.</summary>
  /// <param name="reason">An optional `System.EnterpriseServices.BOID` that indicates why the transaction is being aborted. This parameter can be `null`, indicating that no reason for the abort is provided.</param>
  /// <param name="retaining">This value must be `false`.</param>
  /// <param name="async">When `async` is `true`, an asynchronous abort is performed and the caller must use `ITransactionOutcomeEvents` to learn about the outcome of the transaction.</param>
  public void Abort(IntPtr reason, int retaining, int async);

  /// <summary>Commits a transaction.</summary>
  /// <param name="retaining">This value must be `false`.</param>
  /// <param name="commitType">A value taken from the OLE DB enumeration `XACTTC`.</param>
  /// <param name="reserved">This value must be zero.</param>
  public void Commit(int retaining, int commitType, int reserved);

  /// <summary>Retrieves information about a transaction.</summary>
  /// <param name="transactionInformation">Pointer to the caller-allocated `System.EnterpriseServices.XACTTRANSINFO` structure that will receive information about the transaction. This value must not be `null`.</param>
  public void GetTransactionInfo(IntPtr transactionInformation);
}
