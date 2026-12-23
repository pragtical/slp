using System.Data;

/// <summary>Represents a row of data in a `System.Data.DataTable`.</summary>
public class DataRow {

  /// <summary>Gets a value that indicates whether there are errors in a row.</summary>
  /// <returns>`true` if the row contains an error; otherwise, `false`.</returns>
  public bool HasErrors { get; }

  /// <summary>Gets or sets the data stored in the specified `System.Data.DataColumn`.</summary>
  /// <param name="column">A `System.Data.DataColumn` that contains the data.</param>
  /// <exception cref="T:System.ArgumentException">The column does not belong to this table.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `column` is null.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to set a value on a deleted row.</exception>
  /// <exception cref="T:System.InvalidCastException">The data types of the value and the column do not match.</exception>
  /// <returns>An `System.Object` that contains the data.</returns>
  public object Item { get; set; }

  /// <summary>Gets the specified version of data stored in the specified `System.Data.DataColumn`.</summary>
  /// <param name="column">A `System.Data.DataColumn` that contains information about the column.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values that specifies the row version that you want. Possible values are `Default`, `Original`, `Current`, and `Proposed`.</param>
  /// <exception cref="T:System.ArgumentException">The column does not belong to the table.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `column` argument contains null.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have this version of data.</exception>
  /// <returns>An `System.Object` that contains the data.</returns>
  public object Item { get; }

  /// <summary>Gets or sets the data stored in the column specified by index.</summary>
  /// <param name="columnIndex">The zero-based index of the column.</param>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">Occurs when you try to set a value on a deleted row.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">The `columnIndex` argument is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">Occurs when you set the value and the new value's `System.Type` does not match `System.Data.DataColumn.DataType`.</exception>
  /// <returns>An `System.Object` that contains the data.</returns>
  public object Item { get; set; }

  /// <summary>Gets the data stored in the column, specified by index and version of the data to retrieve.</summary>
  /// <param name="columnIndex">The zero-based index of the column.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values that specifies the row version that you want. Possible values are `Default`, `Original`, `Current`, and `Proposed`.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The `columnIndex` argument is out of range.</exception>
  /// <exception cref="T:System.InvalidCastException">The data types of the value and the column do not match.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have this version of data.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">An attempt was made to set a value on a deleted row.</exception>
  /// <returns>An `System.Object` that contains the data.</returns>
  public object Item { get; }

  /// <summary>Gets or sets the data stored in the column specified by name.</summary>
  /// <param name="columnName">The name of the column.</param>
  /// <exception cref="T:System.ArgumentException">The column specified by `columnName` cannot be found.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">Occurs when you try to set a value on a deleted row.</exception>
  /// <exception cref="T:System.InvalidCastException">Occurs when you set a value and its `System.Type` does not match `System.Data.DataColumn.DataType`.</exception>
  /// <exception cref="T:System.Data.NoNullAllowedException">Occurs when you try to insert a null value into a column where `System.Data.DataColumn.AllowDBNull` is set to `false`.</exception>
  /// <returns>An `System.Object` that contains the data.</returns>
  public object Item { get; set; }

  /// <summary>Gets the specified version of data stored in the named column.</summary>
  /// <param name="columnName">The name of the column.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values that specifies the row version that you want. Possible values are `Default`, `Original`, `Current`, and `Proposed`.</param>
  /// <exception cref="T:System.ArgumentException">The column specified by `columnName` cannot be found.</exception>
  /// <exception cref="T:System.InvalidCastException">The data types of the value and the column do not match.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have this version of data.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">The row was deleted.</exception>
  /// <returns>An `System.Object` that contains the data.</returns>
  public object Item { get; }

  /// <summary>Gets or sets all the values for this row through an array.</summary>
  /// <exception cref="T:System.ArgumentException">The array is larger than the number of columns in the table.</exception>
  /// <exception cref="T:System.InvalidCastException">A value in the array does not match its `System.Data.DataColumn.DataType` in its respective `System.Data.DataColumn`.</exception>
  /// <exception cref="T:System.Data.ConstraintException">An edit broke a constraint.</exception>
  /// <exception cref="T:System.Data.ReadOnlyException">An edit tried to change the value of a read-only column.</exception>
  /// <exception cref="T:System.Data.NoNullAllowedException">An edit tried to put a null value in a column where `System.Data.DataColumn.AllowDBNull` of the `System.Data.DataColumn` object is `false`.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">The row has been deleted.</exception>
  /// <returns>An array of type `System.Object`.</returns>
  public object[] ItemArray { get; set; }

  /// <summary>Gets or sets the custom error description for a row.</summary>
  /// <returns>The text describing an error.</returns>
  public string RowError { get; set; }

  /// <summary>Gets the current state of the row with regard to its relationship to the `System.Data.DataRowCollection`.</summary>
  /// <returns>One of the `System.Data.DataRowState` values.</returns>
  public DataRowState RowState { get; }

  /// <summary>Gets the `System.Data.DataTable` for which this row has a schema.</summary>
  /// <returns>The `System.Data.DataTable` to which this row belongs.</returns>
  public DataTable Table { get; }

  /// <summary>Commits all the changes made to this row since the last time `System.Data.DataRow.AcceptChanges` was called.</summary>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  public void AcceptChanges();

  /// <summary>Starts an edit operation on a `System.Data.DataRow` object.</summary>
  /// <exception cref="T:System.Data.InRowChangingEventException">The method was called inside the `System.Data.DataTable.RowChanging` event.</exception>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">The method was called upon a deleted row.</exception>
  public void BeginEdit();

  /// <summary>Cancels the current edit on the row.</summary>
  /// <exception cref="T:System.Data.InRowChangingEventException">The method was called inside the `System.Data.DataTable.RowChanging` event.</exception>
  public void CancelEdit();

  /// <summary>Clears the errors for the row. This includes the `System.Data.DataRow.RowError` and errors set with `System.Data.DataRow.SetColumnError(System.Int32,System.String)`.</summary>
  public void ClearErrors();

  /// <summary>Deletes the `System.Data.DataRow`.</summary>
  /// <exception cref="T:System.Data.DeletedRowInaccessibleException">The `System.Data.DataRow` has already been deleted.</exception>
  public void Delete();

  /// <summary>Ends the edit occurring on the row.</summary>
  /// <exception cref="T:System.Data.InRowChangingEventException">The method was called inside the `System.Data.DataTable.RowChanging` event.</exception>
  /// <exception cref="T:System.Data.ConstraintException">The edit broke a constraint.</exception>
  /// <exception cref="T:System.Data.ReadOnlyException">The row belongs to the table and the edit tried to change the value of a read-only column.</exception>
  /// <exception cref="T:System.Data.NoNullAllowedException">The edit tried to put a null value into a column where `System.Data.DataColumn.AllowDBNull` is false.</exception>
  public void EndEdit();

  /// <summary>Gets the child rows of this `System.Data.DataRow` using the specified `System.Data.DataRelation`.</summary>
  /// <param name="relation">The `System.Data.DataRelation` to use.</param>
  /// <exception cref="T:System.ArgumentException">The relation and row do not belong to the same table.</exception>
  /// <exception cref="T:System.ArgumentNullException">The relation is `null`.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have this version of data.</exception>
  /// <returns>An array of `System.Data.DataRow` objects or an array of length zero.</returns>
  public DataRow[] GetChildRows(DataRelation relation);

  /// <summary>Gets the child rows of a `System.Data.DataRow` using the specified `System.Data.DataRelation`, and `System.Data.DataRowVersion`.</summary>
  /// <param name="relation">The `System.Data.DataRelation` to use.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values specifying the version of the data to get. Possible values are `Default`, `Original`, `Current`, and `Proposed`.</param>
  /// <exception cref="T:System.ArgumentException">The relation and row do not belong to the same table.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `relation` is `null`.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have the requested `System.Data.DataRowVersion`.</exception>
  /// <returns>An array of `System.Data.DataRow` objects.</returns>
  public DataRow[] GetChildRows(DataRelation relation, DataRowVersion version);

  /// <summary>Gets the child rows of a `System.Data.DataRow` using the specified `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`.</summary>
  /// <param name="relationName">The `System.Data.DataRelation.RelationName` of the `System.Data.DataRelation` to use.</param>
  /// <exception cref="T:System.ArgumentException">The relation and row do not belong to the same table.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <returns>An array of `System.Data.DataRow` objects or an array of length zero.</returns>
  public DataRow[] GetChildRows(string relationName);

  /// <summary>Gets the child rows of a `System.Data.DataRow` using the specified `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`, and `System.Data.DataRowVersion`.</summary>
  /// <param name="relationName">The `System.Data.DataRelation.RelationName` of the `System.Data.DataRelation` to use.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values specifying the version of the data to get. Possible values are `Default`, `Original`, `Current`, and `Proposed`.</param>
  /// <exception cref="T:System.ArgumentException">The relation and row do not belong to the same table.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have the requested `System.Data.DataRowVersion`.</exception>
  /// <returns>An array of `System.Data.DataRow` objects or an array of length zero.</returns>
  public DataRow[] GetChildRows(string relationName, DataRowVersion version);

  /// <summary>Gets the error description of the specified `System.Data.DataColumn`.</summary>
  /// <param name="column">A `System.Data.DataColumn`.</param>
  /// <returns>The text of the error description.</returns>
  public string GetColumnError(DataColumn column);

  /// <summary>Gets the error description for the column specified by index.</summary>
  /// <param name="columnIndex">The zero-based index of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The `columnIndex` argument is out of range.</exception>
  /// <returns>The text of the error description.</returns>
  public string GetColumnError(int columnIndex);

  /// <summary>Gets the error description for a column, specified by name.</summary>
  /// <param name="columnName">The name of the column.</param>
  /// <returns>The text of the error description.</returns>
  public string GetColumnError(string columnName);

  /// <summary>Gets an array of columns that have errors.</summary>
  /// <returns>An array of `System.Data.DataColumn` objects that contain errors.</returns>
  public DataColumn[] GetColumnsInError();

  /// <summary>Gets the parent row of a `System.Data.DataRow` using the specified `System.Data.DataRelation`.</summary>
  /// <param name="relation">The `System.Data.DataRelation` to use.</param>
  /// <exception cref="T:System.ArgumentNullException">The `relation` does not belong to the `System.Data.DataTable`. -or- The row is `null`.</exception>
  /// <exception cref="T:System.Data.DataException">A child row has multiple parents.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">This row does not belong to the child table of the `System.Data.DataRelation` object.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to a table.</exception>
  /// <returns>The parent `System.Data.DataRow` of the current row.</returns>
  public DataRow GetParentRow(DataRelation relation);

  /// <summary>Gets the parent row of a `System.Data.DataRow` using the specified `System.Data.DataRelation`, and `System.Data.DataRowVersion`.</summary>
  /// <param name="relation">The `System.Data.DataRelation` to use.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values specifying the version of the data to get.</param>
  /// <exception cref="T:System.ArgumentNullException">The row is `null`. -or- The `relation` does not belong to this table's parent relations.</exception>
  /// <exception cref="T:System.Data.DataException">A child row has multiple parents.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The relation's child table is not the table the row belongs to.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to a table.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have this version of data.</exception>
  /// <returns>The parent `System.Data.DataRow` of the current row.</returns>
  public DataRow GetParentRow(DataRelation relation, DataRowVersion version);

  /// <summary>Gets the parent row of a `System.Data.DataRow` using the specified `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`.</summary>
  /// <param name="relationName">The `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`.</param>
  /// <exception cref="T:System.ArgumentException">The relation and row do not belong to the same table.</exception>
  /// <exception cref="T:System.Data.DataException">A child row has multiple parents.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <returns>The parent `System.Data.DataRow` of the current row.</returns>
  public DataRow GetParentRow(string relationName);

  /// <summary>Gets the parent row of a `System.Data.DataRow` using the specified `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`, and `System.Data.DataRowVersion`.</summary>
  /// <param name="relationName">The `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values.</param>
  /// <exception cref="T:System.ArgumentException">The relation and row do not belong to the same table.</exception>
  /// <exception cref="T:System.Data.DataException">A child row has multiple parents.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have the requested `System.Data.DataRowVersion`.</exception>
  /// <returns>The parent `System.Data.DataRow` of the current row.</returns>
  public DataRow GetParentRow(string relationName, DataRowVersion version);

  /// <summary>Gets the parent rows of a `System.Data.DataRow` using the specified `System.Data.DataRelation`.</summary>
  /// <param name="relation">The `System.Data.DataRelation` to use.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Data.DataRelation` does not belong to this row's `System.Data.DataSet`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The row is `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The relation's child table is not the table the row belongs to.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to a `System.Data.DataTable`.</exception>
  /// <returns>An array of `System.Data.DataRow` objects or an array of length zero.</returns>
  public DataRow[] GetParentRows(DataRelation relation);

  /// <summary>Gets the parent rows of a `System.Data.DataRow` using the specified `System.Data.DataRelation`, and `System.Data.DataRowVersion`.</summary>
  /// <param name="relation">The `System.Data.DataRelation` to use.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values specifying the version of the data to get.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Data.DataRelation` does not belong to this row's `System.Data.DataSet`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The row is `null`.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The relation's child table is not the table the row belongs to.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to a `System.Data.DataTable`.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have the requested `System.Data.DataRowVersion`.</exception>
  /// <returns>An array of `System.Data.DataRow` objects or an array of length zero.</returns>
  public DataRow[] GetParentRows(DataRelation relation, DataRowVersion version);

  /// <summary>Gets the parent rows of a `System.Data.DataRow` using the specified `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`.</summary>
  /// <param name="relationName">The `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`.</param>
  /// <exception cref="T:System.ArgumentException">The relation and row do not belong to the same table.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <returns>An array of `System.Data.DataRow` objects or an array of length zero.</returns>
  public DataRow[] GetParentRows(string relationName);

  /// <summary>Gets the parent rows of a `System.Data.DataRow` using the specified `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`, and `System.Data.DataRowVersion`.</summary>
  /// <param name="relationName">The `System.Data.DataRelation.RelationName` of a `System.Data.DataRelation`.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values specifying the version of the data to get. Possible values are `Default`, `Original`, `Current`, and `Proposed`.</param>
  /// <exception cref="T:System.ArgumentException">The relation and row do not belong to the same table.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have the requested `System.Data.DataRowVersion`.</exception>
  /// <returns>An array of `System.Data.DataRow` objects or an array of length zero.</returns>
  public DataRow[] GetParentRows(string relationName, DataRowVersion version);

  /// <summary>Gets a value that indicates whether a specified version exists.</summary>
  /// <param name="version">One of the `System.Data.DataRowVersion` values that specifies the row version.</param>
  /// <returns>`true` if the version exists; otherwise, `false`.</returns>
  public bool HasVersion(DataRowVersion version);

  /// <summary>Gets a value that indicates whether the specified `System.Data.DataColumn` contains a null value.</summary>
  /// <param name="column">A `System.Data.DataColumn`.</param>
  /// <exception cref="T:System.ArgumentNullException">`column` is `null`.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <returns>`true` if the column contains a null value; otherwise, `false`.</returns>
  public bool IsNull(DataColumn column);

  /// <summary>Gets a value that indicates whether the specified `System.Data.DataColumn` and `System.Data.DataRowVersion` contains a null value.</summary>
  /// <param name="column">A `System.Data.DataColumn`.</param>
  /// <param name="version">One of the `System.Data.DataRowVersion` values that specifies the row version. Possible values are `Default`, `Original`, `Current`, and `Proposed`.</param>
  /// <exception cref="T:System.ArgumentNullException">`column` is `null`.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <exception cref="T:System.Data.VersionNotFoundException">The row does not have the requested `version`.</exception>
  /// <returns>`true` if the column contains a null value; otherwise, `false`.</returns>
  public bool IsNull(DataColumn column, DataRowVersion version);

  /// <summary>Gets a value that indicates whether the column at the specified index contains a null value.</summary>
  /// <param name="columnIndex">The zero-based index of the column.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">No column corresponds to the index specified by `columnIndex`.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <returns>`true` if the column contains a null value; otherwise, `false`.</returns>
  public bool IsNull(int columnIndex);

  /// <summary>Gets a value that indicates whether the named column contains a null value.</summary>
  /// <param name="columnName">The name of the column.</param>
  /// <exception cref="T:System.ArgumentException">The column specified by `columnName` cannot be found.</exception>
  /// <exception cref="T:System.ArgumentNullException">`columnName` is `null`.</exception>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  /// <returns>`true` if the column contains a null value; otherwise, `false`.</returns>
  public bool IsNull(string columnName);

  /// <summary>Rejects all changes made to the row since `System.Data.DataRow.AcceptChanges` was last called.</summary>
  /// <exception cref="T:System.Data.RowNotInTableException">The row does not belong to the table.</exception>
  public void RejectChanges();

  /// <summary>Changes the `System.Data.DataRow.RowState` of a `System.Data.DataRow` to `Added`.</summary>
  public void SetAdded();

  /// <summary>Sets the error description for a column specified as a `System.Data.DataColumn`.</summary>
  /// <param name="column">The `System.Data.DataColumn` to set the error description for.</param>
  /// <param name="error">The error description.</param>
  public void SetColumnError(DataColumn column, string error);

  /// <summary>Sets the error description for a column specified by index.</summary>
  /// <param name="columnIndex">The zero-based index of the column.</param>
  /// <param name="error">The error description.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">The `columnIndex` argument is out of range</exception>
  public void SetColumnError(int columnIndex, string error);

  /// <summary>Sets the error description for a column specified by name.</summary>
  /// <param name="columnName">The name of the column.</param>
  /// <param name="error">The error description.</param>
  public void SetColumnError(string columnName, string error);

  /// <summary>Changes the `System.Data.DataRow.RowState` of a `System.Data.DataRow` to `Modified`.</summary>
  public void SetModified();

  /// <summary>Sets the parent row of a `System.Data.DataRow` with specified new parent `System.Data.DataRow`.</summary>
  /// <param name="parentRow">The new parent `System.Data.DataRow`.</param>
  public void SetParentRow(DataRow parentRow);

  /// <summary>Sets the parent row of a `System.Data.DataRow` with specified new parent `System.Data.DataRow` and `System.Data.DataRelation`.</summary>
  /// <param name="parentRow">The new parent `System.Data.DataRow`.</param>
  /// <param name="relation">The relation `System.Data.DataRelation` to use.</param>
  /// <exception cref="T:System.Data.RowNotInTableException">One of the rows does not belong to a table</exception>
  /// <exception cref="T:System.ArgumentNullException">One of the rows is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The relation does not belong to the `System.Data.DataRelationCollection` of the `System.Data.DataSet` object.</exception>
  /// <exception cref="T:System.Data.InvalidConstraintException">The relation's child `System.Data.DataTable` is not the table this row belongs to.</exception>
  public void SetParentRow(DataRow parentRow, DataRelation relation);
}
