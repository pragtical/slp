using System.ComponentModel.Design;

/// <summary>Provides data for the `System.ComponentModel.Design.IDesignerHost.TransactionClosed` and `System.ComponentModel.Design.IDesignerHost.TransactionClosing` events.</summary>
public class DesignerTransactionCloseEventArgs : EventArgs {

  /// <summary>Gets a value indicating whether this is the last transaction to close.</summary>
  /// <returns>`true`, if this is the last transaction to close; otherwise, `false`.</returns>
  public bool LastTransaction { get; }

  /// <summary>Indicates whether the designer called `System.ComponentModel.Design.DesignerTransaction.Commit` on the transaction.</summary>
  /// <returns>`true` if the designer called `System.ComponentModel.Design.DesignerTransaction.Commit` on the transaction; otherwise, `false`.</returns>
  public bool TransactionCommitted { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.DesignerTransactionCloseEventArgs` class, using the specified value that indicates whether the designer called `System.ComponentModel.Design.DesignerTransaction.Commit` on the transaction.</summary>
  /// <param name="commit">A value indicating whether the transaction was committed.</param>
  public DesignerTransactionCloseEventArgs(bool commit);

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.DesignerTransactionCloseEventArgs` class.</summary>
  /// <param name="commit">A value indicating whether the transaction was committed.</param>
  /// <param name="lastTransaction">`true` if this is the last transaction to close; otherwise, `false`.</param>
  public DesignerTransactionCloseEventArgs(bool commit, bool lastTransaction);
}
