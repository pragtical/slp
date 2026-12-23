using System.Data;

/// <summary>Represents the default settings for `System.Data.DataView.ApplyDefaultSort`, `System.Data.DataView.DataViewManager`, `System.Data.DataView.RowFilter`, `System.Data.DataView.RowStateFilter`, `System.Data.DataView.Sort`, and `System.Data.DataView.Table` for DataViews created from the `System.Data.DataViewManager`.</summary>
public class DataViewSetting {

  /// <summary>Gets or sets a value indicating whether to use the default sort.</summary>
  /// <returns>`true` if the default sort is used; otherwise `false`.</returns>
  public bool ApplyDefaultSort { get; set; }

  /// <summary>Gets the `System.Data.DataViewManager` that contains this `System.Data.DataViewSetting`.</summary>
  /// <returns>A `System.Data.DataViewManager` object.</returns>
  public DataViewManager DataViewManager { get; }

  /// <summary>Gets or sets the filter to apply in the `System.Data.DataView`. See `System.Data.DataView.RowFilter` for a code sample using RowFilter.</summary>
  /// <returns>A string that contains the filter to apply.</returns>
  public string RowFilter { get; set; }

  /// <summary>Gets or sets a value indicating whether to display Current, Deleted, Modified Current, ModifiedOriginal, New, Original, Unchanged, or no rows in the `System.Data.DataView`.</summary>
  /// <returns>A value that indicates which rows to display.</returns>
  public DataViewRowState RowStateFilter { get; set; }

  /// <summary>Gets or sets a value indicating the sort to apply in the `System.Data.DataView`.</summary>
  /// <returns>The sort to apply in the `System.Data.DataView`.</returns>
  public string Sort { get; set; }

  /// <summary>Gets the `System.Data.DataTable` to which the `System.Data.DataViewSetting` properties apply.</summary>
  /// <returns>A `System.Data.DataTable` object.</returns>
  public DataTable Table { get; }
}
