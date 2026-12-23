using System.ComponentModel;

/// <summary>Extends the `System.ComponentModel.IBindingList` interface by providing advanced sorting and filtering capabilities.</summary>
public interface IBindingListView {

  /// <summary>Gets or sets the filter to be used to exclude items from the collection of items returned by the data source.</summary>
  /// <returns>The string used to filter items out in the item collection returned by the data source.</returns>
  public string Filter { get; set; }

  /// <summary>Gets the collection of sort descriptions currently applied to the data source.</summary>
  /// <returns>The `System.ComponentModel.ListSortDescriptionCollection` currently applied to the data source.</returns>
  public ListSortDescriptionCollection SortDescriptions { get; }

  /// <summary>Gets a value indicating whether the data source supports advanced sorting.</summary>
  /// <returns>`true` if the data source supports advanced sorting; otherwise, `false`.</returns>
  public bool SupportsAdvancedSorting { get; }

  /// <summary>Gets a value indicating whether the data source supports filtering.</summary>
  /// <returns>`true` if the data source supports filtering; otherwise, `false`.</returns>
  public bool SupportsFiltering { get; }

  /// <summary>Sorts the data source based on the given `System.ComponentModel.ListSortDescriptionCollection`.</summary>
  /// <param name="sorts">The `System.ComponentModel.ListSortDescriptionCollection` containing the sorts to apply to the data source.</param>
  public void ApplySort(ListSortDescriptionCollection sorts);

  /// <summary>Removes the current filter applied to the data source.</summary>
  public void RemoveFilter();
}
