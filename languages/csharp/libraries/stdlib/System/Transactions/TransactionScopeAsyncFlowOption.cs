using System.Transactions;

/// <summary>Specifies whether transaction flow across thread continuations is enabled for `System.Transactions.TransactionScope`.</summary>
public enum TransactionScopeAsyncFlowOption {

  /// <summary>Specifies that transaction flow across thread continuations is suppressed. This is the default setting if no `TransactionScopeAsyncFlowOption` is specified in the `erload:System.Transactions.TransactionScope.#ctor` constructor.</summary>
  Suppress,

  /// <summary>Specifies that transaction flow across thread continuations is enabled.</summary>
  Enabled,
}
