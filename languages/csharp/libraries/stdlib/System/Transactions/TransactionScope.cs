using System.Transactions;

/// <summary>Makes a code block transactional. This class cannot be inherited.</summary>
public class TransactionScope {

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class.</summary>
  public TransactionScope();

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class and sets the specified transaction as the ambient transaction, so that transactional work done inside the scope uses this transaction.</summary>
  /// <param name="transactionToUse">The transaction to be set as the ambient transaction, so that transactional work done inside the scope uses this transaction.</param>
  public TransactionScope(Transaction transactionToUse);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified timeout value, and sets the specified transaction as the ambient transaction, so that transactional work done inside the scope uses this transaction.</summary>
  /// <param name="transactionToUse">The transaction to be set as the ambient transaction, so that transactional work done inside the scope uses this transaction.</param>
  /// <param name="scopeTimeout">The `System.TimeSpan` after which the transaction scope times out and aborts the transaction.</param>
  public TransactionScope(Transaction transactionToUse, TimeSpan scopeTimeout);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified timeout value and COM+ interoperability requirements, and sets the specified transaction as the ambient transaction, so that transactional work done inside the scope uses this transaction.</summary>
  /// <param name="transactionToUse">The transaction to be set as the ambient transaction, so that transactional work done inside the scope uses this transaction.</param>
  /// <param name="scopeTimeout">The `System.TimeSpan` after which the transaction scope times out and aborts the transaction.</param>
  /// <param name="interopOption">An instance of the `System.Transactions.EnterpriseServicesInteropOption` enumeration that describes how the associated transaction interacts with COM+ transactions.</param>
  public TransactionScope(Transaction transactionToUse, TimeSpan scopeTimeout, EnterpriseServicesInteropOption interopOption);

  /// <summary>[Supported in the .NET Framework 4.5.1 and later versions] Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified timeout value, and sets the specified transaction as the ambient transaction, so that transactional work done inside the scope uses this transaction.</summary>
  /// <param name="transactionToUse">The transaction to be set as the ambient transaction, so that transactional work done inside the scope uses this transaction.</param>
  /// <param name="scopeTimeout">The `System.TimeSpan` after which the transaction scope times out and aborts the transaction.</param>
  /// <param name="asyncFlowOption">An instance of the `System.Transactions.TransactionScopeAsyncFlowOption` enumeration that describes whether the ambient transaction associated with the transaction scope will flow across thread continuations when using Task or async/await .NET async programming patterns.</param>
  public TransactionScope(Transaction transactionToUse, TimeSpan scopeTimeout, TransactionScopeAsyncFlowOption asyncFlowOption);

  /// <summary>[Supported in the .NET Framework 4.5.1 and later versions] Initializes a new instance of the `System.Transactions.TransactionScope` class and sets the specified transaction as the ambient transaction, so that transactional work done inside the scope uses this transaction.</summary>
  /// <param name="transactionToUse">The transaction to be set as the ambient transaction, so that transactional work done inside the scope uses this transaction.</param>
  /// <param name="asyncFlowOption">An instance of the `System.Transactions.TransactionScopeAsyncFlowOption` enumeration that describes whether the ambient transaction associated with the transaction scope will flow across thread continuations when using Task or async/await .NET async programming patterns.</param>
  public TransactionScope(Transaction transactionToUse, TransactionScopeAsyncFlowOption asyncFlowOption);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified asynchronous flow option.</summary>
  /// <param name="asyncFlowOption">An instance of the `System.Transactions.TransactionScopeAsyncFlowOption` enumeration that describes whether the ambient transaction associated with the transaction scope will flow across thread continuations when using Task or async/await .NET async programming patterns.</param>
  public TransactionScope(TransactionScopeAsyncFlowOption asyncFlowOption);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified requirements.</summary>
  /// <param name="scopeOption">An instance of the `System.Transactions.TransactionScopeOption` enumeration that describes the transaction requirements associated with this transaction scope.</param>
  public TransactionScope(TransactionScopeOption scopeOption);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified timeout value and requirements.</summary>
  /// <param name="scopeOption">An instance of the `System.Transactions.TransactionScopeOption` enumeration that describes the transaction requirements associated with this transaction scope.</param>
  /// <param name="scopeTimeout">The `System.TimeSpan` after which the transaction scope times out and aborts the transaction.</param>
  public TransactionScope(TransactionScopeOption scopeOption, TimeSpan scopeTimeout);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified timeout value, requirements, and asynchronous flow option.</summary>
  /// <param name="scopeOption">An instance of the `System.Transactions.TransactionScopeOption` enumeration that describes the transaction requirements associated with this transaction scope.</param>
  /// <param name="scopeTimeout">The `System.TimeSpan` after which the transaction scope times out and aborts the transaction.</param>
  /// <param name="asyncFlowOption">An instance of the `System.Transactions.TransactionScopeAsyncFlowOption` enumeration that describes whether the ambient transaction associated with the transaction scope will flow across thread continuations when using Task or async/await .NET async programming patterns.</param>
  public TransactionScope(TransactionScopeOption scopeOption, TimeSpan scopeTimeout, TransactionScopeAsyncFlowOption asyncFlowOption);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified requirements.</summary>
  /// <param name="scopeOption">An instance of the `System.Transactions.TransactionScopeOption` enumeration that describes the transaction requirements associated with this transaction scope.</param>
  /// <param name="transactionOptions">A `System.Transactions.TransactionOptions` structure that describes the transaction options to use if a new transaction is created. If an existing transaction is used, the timeout value in this parameter applies to the transaction scope. If that time expires before the scope is disposed, the transaction is aborted.</param>
  public TransactionScope(TransactionScopeOption scopeOption, TransactionOptions transactionOptions);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified scope and COM+ interoperability requirements, and transaction options.</summary>
  /// <param name="scopeOption">An instance of the `System.Transactions.TransactionScopeOption` enumeration that describes the transaction requirements associated with this transaction scope.</param>
  /// <param name="transactionOptions">A `System.Transactions.TransactionOptions` structure that describes the transaction options to use if a new transaction is created. If an existing transaction is used, the timeout value in this parameter applies to the transaction scope. If that time expires before the scope is disposed, the transaction is aborted.</param>
  /// <param name="interopOption">An instance of the `System.Transactions.EnterpriseServicesInteropOption` enumeration that describes how the associated transaction interacts with COM+ transactions.</param>
  public TransactionScope(TransactionScopeOption scopeOption, TransactionOptions transactionOptions, EnterpriseServicesInteropOption interopOption);

  /// <summary>[Supported in the .NET Framework 4.5.1 and later versions] Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified requirements and asynchronous flow option.</summary>
  /// <param name="scopeOption">An instance of the `System.Transactions.TransactionScopeOption` enumeration that describes the transaction requirements associated with this transaction scope.</param>
  /// <param name="transactionOptions">A `System.Transactions.TransactionOptions` structure that describes the transaction options to use if a new transaction is created. If an existing transaction is used, the timeout value in this parameter applies to the transaction scope. If that time expires before the scope is disposed, the transaction is aborted.</param>
  /// <param name="asyncFlowOption">An instance of the `System.Transactions.TransactionScopeAsyncFlowOption` enumeration that describes whether the ambient transaction associated with the transaction scope will flow across thread continuations when using Task or async/await .NET async programming patterns.</param>
  public TransactionScope(TransactionScopeOption scopeOption, TransactionOptions transactionOptions, TransactionScopeAsyncFlowOption asyncFlowOption);

  /// <summary>Initializes a new instance of the `System.Transactions.TransactionScope` class with the specified requirements and asynchronous flow option.</summary>
  /// <param name="scopeOption">An instance of the `System.Transactions.TransactionScopeOption` enumeration that describes the transaction requirements associated with this transaction scope.</param>
  /// <param name="asyncFlowOption">An instance of the `System.Transactions.TransactionScopeAsyncFlowOption` enumeration that describes whether the ambient transaction associated with the transaction scope will flow across thread continuations when using Task or async/await .NET async programming patterns.</param>
  public TransactionScope(TransactionScopeOption scopeOption, TransactionScopeAsyncFlowOption asyncFlowOption);

  /// <summary>Indicates that all operations within the scope are completed successfully.</summary>
  /// <exception cref="T:System.InvalidOperationException">This method has already been called once.</exception>
  public void Complete();

  /// <summary>Ends the transaction scope.</summary>
  public void Dispose();
}
