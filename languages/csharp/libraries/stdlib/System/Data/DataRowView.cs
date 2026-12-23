using System.Data;

/// <summary>Represents a customized view of a `System.Data.DataRow`.</summary>
public class DataRowView {

  /// <summary>Gets the `System.Data.DataView` to which this row belongs.</summary>
  /// <returns>The `DataView` to which this row belongs.</returns>
  public DataView DataView { get; }

  /// <summary>Indicates whether the row is in edit mode.</summary>
  /// <returns>`true` if the row is in edit mode; otherwise `false`.</returns>
  public bool IsEdit { get; }

  /// <summary>Indicates whether a `System.Data.DataRowView` is new.</summary>
  /// <returns>`true` if the row is new; otherwise `false`.</returns>
  public bool IsNew { get; }

  /// <summary>Gets or sets a value in a specified column.</summary>
  /// <param name="ndx">The column index.</param>
  /// <exception cref="T:System.Data.DataException">The `System.Data.DataRowView.DataView` doesn't allow edits and `System.Data.DataRowView` is not new.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">No column corresponds to that index value.</exception>
  /// <returns>The value of the column.</returns>
  public object Item { get; set; }

  /// <summary>Gets or sets a value in a specified column.</summary>
  /// <param name="property">String that contains the specified column.</param>
  /// <exception cref="T:System.ArgumentException">A column with the specified name or relation was not found. -or- The `System.Data.DataRowView.DataView` doesn't allow edits and `System.Data.DataRowView` is not new.</exception>
  /// <exception cref="T:System.Data.DataException">Unmatched `property` when setting a value.</exception>
  /// <returns>The value of the column.</returns>
  public object Item { get; set; }

  /// <summary>Gets the `System.Data.DataRow` being viewed.</summary>
  /// <returns>The `System.Data.DataRow` being viewed by the `System.Data.DataRowView`.</returns>
  public DataRow Row { get; }

  /// <summary>Gets the current version description of the `System.Data.DataRow`.</summary>
  /// <returns>One of the `System.Data.DataRowVersion` values. Possible values for the `System.Data.DataRowView.RowVersion` property are `Default`, `Original`, `Current`, and `Proposed`.</returns>
  public DataRowVersion RowVersion { get; }

  /// <summary>Event that is raised when a `System.Data.DataRowView` property is changed.</summary>
  public event PropertyChangedEventHandler PropertyChanged;

  /// <summary>Begins an edit procedure.</summary>
  public void BeginEdit();

  /// <summary>Cancels an edit procedure.</summary>
  public void CancelEdit();

  /// <summary>Returns a `System.Data.DataView` for the child `System.Data.DataTable` with the specified child `System.Data.DataRelation`.</summary>
  /// <param name="relation">The `System.Data.DataRelation` object.</param>
  /// <returns>a `System.Data.DataView` for the child `System.Data.DataTable`.</returns>
  public DataView CreateChildView(DataRelation relation);

  /// <summary>Returns a `System.Data.DataView` for the child `System.Data.DataTable` with the specified `System.Data.DataRelation` and parent.</summary>
  /// <param name="relation">The `System.Data.DataRelation` object.</param>
  /// <param name="followParent">The parent object.</param>
  /// <exception cref="T:System.ArgumentException">`relation` is `null`.</exception>
  /// <returns>A `System.Data.DataView` for the child `System.Data.DataTable`.</returns>
  public DataView CreateChildView(DataRelation relation, bool followParent);

  /// <summary>Returns a `System.Data.DataView` for the child `System.Data.DataTable` with the specified child `System.Data.DataRelation` name.</summary>
  /// <param name="relationName">A string containing the `System.Data.DataRelation` name.</param>
  /// <returns>a `System.Data.DataView` for the child `System.Data.DataTable`.</returns>
  public DataView CreateChildView(string relationName);

  /// <summary>Returns a `System.Data.DataView` for the child `System.Data.DataTable` with the specified `System.Data.DataRelation` name and parent.</summary>
  /// <param name="relationName">A string containing the `System.Data.DataRelation` name.</param>
  /// <param name="followParent">`true` to keep the created child view in sync with the parent; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`relationName` could not be matched.</exception>
  /// <returns>a `System.Data.DataView` for the child `System.Data.DataTable`.</returns>
  public DataView CreateChildView(string relationName, bool followParent);

  /// <summary>Deletes a row.</summary>
  public void Delete();

  /// <summary>Commits changes to the underlying `System.Data.DataRow` and ends the editing session that was begun with `System.Data.DataRowView.BeginEdit`. Use `System.Data.DataRowView.CancelEdit` to discard the changes made to the `System.Data.DataRow`.</summary>
  public void EndEdit();

  /// <summary>Gets a value indicating whether the current `System.Data.DataRowView` is identical to the specified object.</summary>
  /// <param name="other">An `System.Object` to be compared.</param>
  /// <returns>`true` if `other` is a `System.Data.DataRowView` and it returns the same row as the current `System.Data.DataRowView`; otherwise `false`.</returns>
  public bool Equals(object other);

  /// <summary>Returns the hash code of the `System.Data.DataRow` object.</summary>
  /// <returns>A 32-bit signed integer hash code 1, which represents Boolean `true` if the value of this instance is nonzero; otherwise the integer zero, which represents Boolean `false`.</returns>
  public int GetHashCode();
}
