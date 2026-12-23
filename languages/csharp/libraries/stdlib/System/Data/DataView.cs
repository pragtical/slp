using System.Data;

/// <summary>Represents a databindable, customized view of a `System.Data.DataTable` for sorting, filtering, searching, editing, and navigation. The `System.Data.DataView` does not store data, but instead represents a connected view of its corresponding `System.Data.DataTable`. Changes to the `System.Data.DataView`'s data will affect the `System.Data.DataTable`. Changes to the `System.Data.DataTable`'s data will affect all `System.Data.DataView`s associated with it.</summary>
public class DataView : MarshalByValueComponent {

  /// <summary>Gets or sets a value that indicates whether deletes are allowed.</summary>
  /// <returns>`true`, if deletes are allowed; otherwise, `false`.</returns>
  public bool AllowDelete { get; set; }

  /// <summary>Gets or sets a value that indicates whether edits are allowed.</summary>
  /// <returns>`true`, if edits are allowed; otherwise, `false`.</returns>
  public bool AllowEdit { get; set; }

  /// <summary>Gets or sets a value that indicates whether the new rows can be added by using the `System.Data.DataView.AddNew` method.</summary>
  /// <returns>`true`, if new rows can be added; otherwise, `false`.</returns>
  public bool AllowNew { get; set; }

  /// <summary>Gets or sets a value that indicates whether to use the default sort. The default sort is (ascending) by all primary keys as specified by `System.Data.DataTable.PrimaryKey`.</summary>
  /// <returns>`true`, if the default sort is used; otherwise, `false`.</returns>
  public bool ApplyDefaultSort { get; set; }

  /// <summary>Gets the number of records in the `System.Data.DataView` after `System.Data.DataView.RowFilter` and `System.Data.DataView.RowStateFilter` have been applied.</summary>
  /// <returns>The number of records in the `System.Data.DataView`.</returns>
  public int Count { get; }

  /// <summary>Gets the `System.Data.DataViewManager` associated with this view.</summary>
  /// <returns>The `DataViewManager` that created this view. If this is the default `System.Data.DataView` for a `System.Data.DataTable`, the `DataViewManager` property returns the default `DataViewManager` for the `DataSet`. Otherwise, if the `DataView` was created without a `DataViewManager`, this property is `null`.</returns>
  public DataViewManager DataViewManager { get; }

  /// <summary>Gets a value that indicates whether the component is initialized.</summary>
  /// <returns>`true` to indicate the component has completed initialization; otherwise, `false`.</returns>
  public bool IsInitialized { get; }

  /// <summary>Gets a row of data from a specified table.</summary>
  /// <param name="recordIndex">The index of a record in the `System.Data.DataTable`.</param>
  /// <returns>A `System.Data.DataRowView` of the row that you want.</returns>
  public DataRowView Item { get; }

  /// <summary>Gets or sets the expression used to filter which rows are viewed in the `System.Data.DataView`.</summary>
  /// <returns>A string that specifies how rows are to be filtered.</returns>
  public string RowFilter { get; set; }

  /// <summary>Gets or sets the row state filter used in the `System.Data.DataView`.</summary>
  /// <returns>One of the `System.Data.DataViewRowState` values.</returns>
  public DataViewRowState RowStateFilter { get; set; }

  /// <summary>Gets or sets the sort column or columns, and sort order for the `System.Data.DataView`.</summary>
  /// <returns>A string that contains the column name followed by "ASC" (ascending) or "DESC" (descending). Columns are sorted ascending by default. Multiple columns can be separated by commas.</returns>
  public string Sort { get; set; }

  /// <summary>Gets or sets the source `System.Data.DataTable`.</summary>
  /// <returns>A `System.Data.DataTable` that provides the data for this view.</returns>
  public DataTable Table { get; set; }

  /// <summary>Occurs when initialization of the `System.Data.DataView` is completed.</summary>
  public event EventHandler Initialized;

  /// <summary>Occurs when the list managed by the `System.Data.DataView` changes.</summary>
  public event ListChangedEventHandler ListChanged;

  /// <summary>Initializes a new instance of the `System.Data.DataView` class.</summary>
  public DataView();

  /// <summary>Initializes a new instance of the `System.Data.DataView` class with the specified `System.Data.DataTable`.</summary>
  /// <param name="table">A `System.Data.DataTable` to add to the `System.Data.DataView`.</param>
  public DataView(DataTable table);

  /// <summary>Initializes a new instance of the `System.Data.DataView` class with the specified `System.Data.DataTable`, `System.Data.DataView.RowFilter`, `System.Data.DataView.Sort`, and `System.Data.DataViewRowState`.</summary>
  /// <param name="table">A `System.Data.DataTable` to add to the `System.Data.DataView`.</param>
  /// <param name="RowFilter">A `System.Data.DataView.RowFilter` to apply to the `System.Data.DataView`.</param>
  /// <param name="Sort">A `System.Data.DataView.Sort` to apply to the `System.Data.DataView`.</param>
  /// <param name="RowState">A `System.Data.DataViewRowState` to apply to the `System.Data.DataView`.</param>
  public DataView(DataTable table, string RowFilter, string Sort, DataViewRowState RowState);

  /// <summary>Adds a new row to the `System.Data.DataView`.</summary>
  /// <returns>A new `System.Data.DataRowView` object.</returns>
  public DataRowView AddNew();

  /// <summary>Starts the initialization of a `System.Data.DataView` that is used on a form or used by another component. The initialization occurs at runtime.</summary>
  public void BeginInit();

  /// <summary>Copies items into an array. Only for Web Forms Interfaces.</summary>
  /// <param name="array">array to copy into.</param>
  /// <param name="index">index to start at.</param>
  public void CopyTo(Array array, int index);

  /// <summary>Deletes a row at the specified index.</summary>
  /// <param name="index">The index of the row to delete.</param>
  public void Delete(int index);

  /// <summary>Ends the initialization of a `System.Data.DataView` that is used on a form or used by another component. The initialization occurs at runtime.</summary>
  public void EndInit();

  /// <summary>Determines whether the specified `System.Data.DataView` instances are considered equal.</summary>
  /// <param name="view">The `System.Data.DataView` to be compared.</param>
  /// <returns>`true` if the two `System.Data.DataView` instances are equal; otherwise, `false`.</returns>
  public bool Equals(DataView view);

  /// <summary>Finds a row in the `System.Data.DataView` by the specified sort key value.</summary>
  /// <param name="key">The object to search for.</param>
  /// <returns>The index of the row in the `System.Data.DataView` that contains the sort key value specified; otherwise -1 if the sort key value does not exist.</returns>
  public int Find(object key);

  /// <summary>Finds a row in the `System.Data.DataView` by the specified sort key values.</summary>
  /// <param name="key">An array of values, typed as `System.Object`.</param>
  /// <returns>The index of the position of the first row in the `System.Data.DataView` that matches the sort key values specified; otherwise -1 if there are no matching sort key values.</returns>
  public int Find(object[] key);

  /// <summary>Returns an array of `System.Data.DataRowView` objects whose columns match the specified sort key value.</summary>
  /// <param name="key">The column value, typed as `System.Object`, to search for.</param>
  /// <returns>An array of `DataRowView` objects whose columns match the specified sort key value; or, if no rows contain the specified sort key values, an empty `DataRowView` array.</returns>
  public DataRowView[] FindRows(object key);

  /// <summary>Returns an array of `System.Data.DataRowView` objects whose columns match the specified sort key value.</summary>
  /// <param name="key">An array of column values, typed as `System.Object`, to search for.</param>
  /// <returns>An array of `DataRowView` objects whose columns match the specified sort key value; or, if no rows contain the specified sort key values, an empty `DataRowView` array.</returns>
  public DataRowView[] FindRows(object[] key);

  /// <summary>Gets an enumerator for this `System.Data.DataView`.</summary>
  /// <returns>An `System.Collections.IEnumerator` for navigating through the list.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Creates and returns a new `System.Data.DataTable` based on rows in an existing `System.Data.DataView`.</summary>
  /// <returns>A new `System.Data.DataTable` instance that contains the requested rows and columns.</returns>
  public DataTable ToTable();

  /// <summary>Creates and returns a new `System.Data.DataTable` based on rows in an existing `System.Data.DataView`.</summary>
  /// <param name="distinct">If `true`, the returned `System.Data.DataTable` contains rows that have distinct values for all its columns. The default value is `false`.</param>
  /// <param name="columnNames">A string array that contains a list of the column names to be included in the returned `System.Data.DataTable`. The `System.Data.DataTable` contains the specified columns in the order they appear within this array.</param>
  /// <returns>A new `System.Data.DataTable` instance that contains the requested rows and columns.</returns>
  public DataTable ToTable(bool distinct, params string[] columnNames);

  /// <summary>Creates and returns a new `System.Data.DataTable` based on rows in an existing `System.Data.DataView`.</summary>
  /// <param name="tableName">The name of the returned `System.Data.DataTable`.</param>
  /// <returns>A new `System.Data.DataTable` instance that contains the requested rows and columns.</returns>
  public DataTable ToTable(string tableName);

  /// <summary>Creates and returns a new `System.Data.DataTable` based on rows in an existing `System.Data.DataView`.</summary>
  /// <param name="tableName">The name of the returned `System.Data.DataTable`.</param>
  /// <param name="distinct">If `true`, the returned `System.Data.DataTable` contains rows that have distinct values for all its columns. The default value is `false`.</param>
  /// <param name="columnNames">A string array that contains a list of the column names to be included in the returned `System.Data.DataTable`. The `DataTable` contains the specified columns in the order they appear within this array.</param>
  /// <returns>A new `System.Data.DataTable` instance that contains the requested rows and columns.</returns>
  public DataTable ToTable(string tableName, bool distinct, params string[] columnNames);
}
