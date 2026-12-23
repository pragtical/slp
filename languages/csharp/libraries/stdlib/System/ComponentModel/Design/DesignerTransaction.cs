using System.ComponentModel.Design;

/// <summary>Provides a way to group a series of design-time actions to improve performance and enable most types of changes to be undone.</summary>
public class DesignerTransaction {

  /// <summary>Gets a value indicating whether the transaction was canceled.</summary>
  /// <returns>`true` if the transaction was canceled; otherwise, `false`.</returns>
  public bool Canceled { get; }

  /// <summary>Gets a value indicating whether the transaction was committed.</summary>
  /// <returns>`true` if the transaction was committed; otherwise, `false`.</returns>
  public bool Committed { get; }

  /// <summary>Gets a description for the transaction.</summary>
  /// <returns>A description for the transaction.</returns>
  public string Description { get; }

  /// <summary>Cancels the transaction and attempts to roll back the changes made by the events of the transaction.</summary>
  public void Cancel();

  /// <summary>Commits this transaction.</summary>
  public void Commit();
}
