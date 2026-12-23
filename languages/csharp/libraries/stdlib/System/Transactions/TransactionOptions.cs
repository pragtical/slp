using System.Transactions;

/// <summary>Contains additional information that specifies transaction behaviors.</summary>
public struct TransactionOptions {

  /// <summary>Gets or sets the isolation level of the transaction.</summary>
  /// <returns>A `System.Transactions.IsolationLevel` enumeration that specifies the isolation level of the transaction.</returns>
  public IsolationLevel IsolationLevel { get; set; }

  /// <summary>Gets or sets the timeout period for the transaction.</summary>
  /// <returns>A `System.TimeSpan` value that specifies the timeout period for the transaction.</returns>
  public TimeSpan Timeout { get; set; }

  /// <summary>Determines whether this `System.Transactions.TransactionOptions` instance and the specified object are equal.</summary>
  /// <param name="obj">The object to compare with this instance.</param>
  /// <returns>`true` if `obj` and this `System.Transactions.TransactionOptions` instance are identical; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Indicates whether the current instance is equal to another instance of the same type.</summary>
  /// <param name="other">An instance to compare with this instance.</param>
  /// <returns>`true` if the current instance is equal to the other instance; otherwise, `false`.</returns>
  public bool Equals(TransactionOptions other);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();
}
