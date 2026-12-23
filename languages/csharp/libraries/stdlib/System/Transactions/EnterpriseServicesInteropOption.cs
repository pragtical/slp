using System.Transactions;

/// <summary>Specifies how distributed transactions interact with COM+ transactions.</summary>
public enum EnterpriseServicesInteropOption {

  /// <summary>There is no synchronization between `System.EnterpriseServices.ContextUtil.Transaction` and `System.Transactions.Transaction.Current`.</summary>
  None,

  /// <summary>Search for an existing COM+ context and synchronize with it if one exists.</summary>
  Automatic,

  /// <summary>The `System.EnterpriseServices` context (which can be retrieved by calling the static method `System.EnterpriseServices.ContextUtil.Transaction` of the `System.EnterpriseServices.ContextUtil` class) and the `System.Transactions` ambient transaction (which can be retrieved by calling the static method `System.Transactions.Transaction.Current` of the `System.Transactions.Transaction` class) are always synchronized. This introduces a performance penalty because new `System.EnterpriseServices` contexts may need to be created.</summary>
  Full,
}
