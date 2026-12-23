using System.Data;

/// <summary>Specifies the transaction locking behavior for the connection.</summary>
public enum IsolationLevel {

  /// <summary>A different isolation level than the one specified is being used, but the level cannot be determined.</summary>
  Unspecified,

  /// <summary>The pending changes from more highly isolated transactions cannot be overwritten.</summary>
  Chaos,

  /// <summary>A dirty read is possible, meaning that no shared locks are issued and no exclusive locks are honored.</summary>
  ReadUncommitted,

  /// <summary>Shared locks are held while the data is being read to avoid dirty reads, but the data can be changed before the end of the transaction, resulting in non-repeatable reads or phantom data.</summary>
  ReadCommitted,

  /// <summary>Locks are placed on all data that is used in a query, preventing other users from updating the data. Prevents non-repeatable reads but phantom rows are still possible.</summary>
  RepeatableRead,

  /// <summary>A range lock is placed on the `System.Data.DataSet`, preventing other users from updating or inserting rows into the dataset until the transaction is complete.</summary>
  Serializable,

  /// <summary>Reduces blocking by storing a version of data that one application can read while another is modifying the same data. Indicates that from one transaction you cannot see changes made in other transactions, even if you requery.</summary>
  Snapshot,
}
