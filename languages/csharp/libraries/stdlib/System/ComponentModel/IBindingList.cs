using System.ComponentModel;

/// <summary>Provides the features required to support both complex and simple scenarios when binding to a data source.</summary>
public interface IBindingList {

  /// <summary>Gets whether you can update items in the list.</summary>
  /// <returns>`true` if you can update the items in the list; otherwise, `false`.</returns>
  public bool AllowEdit { get; }

  /// <summary>Gets whether you can add items to the list using `System.ComponentModel.IBindingList.AddNew`.</summary>
  /// <returns>`true` if you can add items to the list using `System.ComponentModel.IBindingList.AddNew`; otherwise, `false`.</returns>
  public bool AllowNew { get; }

  /// <summary>Gets whether you can remove items from the list, using `System.Collections.IList.Remove(System.Object)` or `System.Collections.IList.RemoveAt(System.Int32)`.</summary>
  /// <returns>`true` if you can remove items from the list; otherwise, `false`.</returns>
  public bool AllowRemove { get; }

  /// <summary>Gets whether the items in the list are sorted.</summary>
  /// <exception cref="T:System.NotSupportedException">`System.ComponentModel.IBindingList.SupportsSorting` is `false`.</exception>
  /// <returns>`true` if `System.ComponentModel.IBindingList.ApplySort(System.ComponentModel.PropertyDescriptor,System.ComponentModel.ListSortDirection)` has been called and `System.ComponentModel.IBindingList.RemoveSort` has not been called; otherwise, `false`.</returns>
  public bool IsSorted { get; }

  /// <summary>Gets the direction of the sort.</summary>
  /// <exception cref="T:System.NotSupportedException">`System.ComponentModel.IBindingList.SupportsSorting` is `false`.</exception>
  /// <returns>One of the `System.ComponentModel.ListSortDirection` values.</returns>
  public ListSortDirection SortDirection { get; }

  /// <summary>Gets the `System.ComponentModel.PropertyDescriptor` that is being used for sorting.</summary>
  /// <exception cref="T:System.NotSupportedException">`System.ComponentModel.IBindingList.SupportsSorting` is `false`.</exception>
  /// <returns>The `System.ComponentModel.PropertyDescriptor` that is being used for sorting.</returns>
  public PropertyDescriptor SortProperty { get; }

  /// <summary>Gets whether a `System.ComponentModel.IBindingList.ListChanged` event is raised when the list changes or an item in the list changes.</summary>
  /// <returns>`true` if a `System.ComponentModel.IBindingList.ListChanged` event is raised when the list changes or when an item changes; otherwise, `false`.</returns>
  public bool SupportsChangeNotification { get; }

  /// <summary>Gets whether the list supports searching using the `System.ComponentModel.IBindingList.Find(System.ComponentModel.PropertyDescriptor,System.Object)` method.</summary>
  /// <returns>`true` if the list supports searching using the `System.ComponentModel.IBindingList.Find(System.ComponentModel.PropertyDescriptor,System.Object)` method; otherwise, `false`.</returns>
  public bool SupportsSearching { get; }

  /// <summary>Gets whether the list supports sorting.</summary>
  /// <returns>`true` if the list supports sorting; otherwise, `false`.</returns>
  public bool SupportsSorting { get; }

  /// <summary>Occurs when the list changes or an item in the list changes.</summary>
  public event ListChangedEventHandler ListChanged;

  /// <summary>Adds the `System.ComponentModel.PropertyDescriptor` to the indexes used for searching.</summary>
  /// <param name="property">The `System.ComponentModel.PropertyDescriptor` to add to the indexes used for searching.</param>
  public void AddIndex(PropertyDescriptor property);

  /// <summary>Adds a new item to the list.</summary>
  /// <exception cref="T:System.NotSupportedException">`System.ComponentModel.IBindingList.AllowNew` is `false`.</exception>
  /// <returns>The item added to the list.</returns>
  public object AddNew();

  /// <summary>Sorts the list based on a `System.ComponentModel.PropertyDescriptor` and a `System.ComponentModel.ListSortDirection`.</summary>
  /// <param name="property">The `System.ComponentModel.PropertyDescriptor` to sort by.</param>
  /// <param name="direction">One of the `System.ComponentModel.ListSortDirection` values.</param>
  /// <exception cref="T:System.NotSupportedException">`System.ComponentModel.IBindingList.SupportsSorting` is `false`.</exception>
  public void ApplySort(PropertyDescriptor property, ListSortDirection direction);

  /// <summary>Returns the index of the row that has the given `System.ComponentModel.PropertyDescriptor`.</summary>
  /// <param name="property">The `System.ComponentModel.PropertyDescriptor` to search on.</param>
  /// <param name="key">The value of the `property` parameter to search for.</param>
  /// <exception cref="T:System.NotSupportedException">`System.ComponentModel.IBindingList.SupportsSearching` is `false`.</exception>
  /// <returns>The index of the row that has the given `System.ComponentModel.PropertyDescriptor`.</returns>
  public int Find(PropertyDescriptor property, object key);

  /// <summary>Removes the `System.ComponentModel.PropertyDescriptor` from the indexes used for searching.</summary>
  /// <param name="property">The `System.ComponentModel.PropertyDescriptor` to remove from the indexes used for searching.</param>
  public void RemoveIndex(PropertyDescriptor property);

  /// <summary>Removes any sort applied using `System.ComponentModel.IBindingList.ApplySort(System.ComponentModel.PropertyDescriptor,System.ComponentModel.ListSortDirection)`.</summary>
  /// <exception cref="T:System.NotSupportedException">`System.ComponentModel.IBindingList.SupportsSorting` is `false`.</exception>
  public void RemoveSort();
}
