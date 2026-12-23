using System.ComponentModel;

/// <summary>Provides a generic collection that supports data binding.</summary>
public class BindingList<T> : Collection<T> {

  /// <summary>Gets or sets a value indicating whether items in the list can be edited.</summary>
  /// <returns>`true` if list items can be edited; otherwise, `false`. The default is `true`.</returns>
  public bool AllowEdit { get; set; }

  /// <summary>Gets or sets a value indicating whether you can add items to the list using the `System.ComponentModel.BindingList.AddNew` method.</summary>
  /// <returns>`true` if you can add items to the list with the `System.ComponentModel.BindingList.AddNew` method; otherwise, `false`. The default depends on the underlying type contained in the list.</returns>
  public bool AllowNew { get; set; }

  /// <summary>Gets or sets a value indicating whether you can remove items from the collection.</summary>
  /// <returns>`true` if you can remove items from the list with the `System.ComponentModel.BindingList.RemoveItem(System.Int32)` method otherwise, `false`. The default is `true`.</returns>
  public bool AllowRemove { get; set; }

  /// <summary>Gets or sets a value indicating whether adding or removing items within the list raises `System.ComponentModel.BindingList.ListChanged` events.</summary>
  /// <returns>`true` if adding or removing items raises `System.ComponentModel.BindingList.ListChanged` events; otherwise, `false`. The default is `true`.</returns>
  public bool RaiseListChangedEvents { get; set; }

  /// <summary>Occurs before an item is added to the list.</summary>
  public event AddingNewEventHandler AddingNew;

  /// <summary>Occurs when the list or an item in the list changes.</summary>
  public event ListChangedEventHandler ListChanged;

  /// <summary>Initializes a new instance of the `System.ComponentModel.BindingList` class using default values.</summary>
  public BindingList();

  /// <summary>Initializes a new instance of the `System.ComponentModel.BindingList` class with the specified list.</summary>
  /// <param name="list">An `System.Collections.Generic.IList` of items to be contained in the `System.ComponentModel.BindingList`.</param>
  public BindingList(IList<T> list);

  /// <summary>Adds a new item to the collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `System.Windows.Forms.BindingSource.AllowNew` property is set to `false`. -or- A public parameterless constructor could not be found for the current item type.</exception>
  /// <returns>The item added to the list.</returns>
  public T AddNew();

  /// <summary>Discards a pending new item.</summary>
  /// <param name="itemIndex">The index of the of the new item to be added.</param>
  public void CancelNew(int itemIndex);

  /// <summary>Commits a pending new item to the collection.</summary>
  /// <param name="itemIndex">The index of the new item to be added.</param>
  public void EndNew(int itemIndex);

  /// <summary>Raises a `System.ComponentModel.BindingList.ListChanged` event of type `System.ComponentModel.ListChangedType.Reset`.</summary>
  public void ResetBindings();

  /// <summary>Raises a `System.ComponentModel.BindingList.ListChanged` event of type `System.ComponentModel.ListChangedType.ItemChanged` for the item at the specified position.</summary>
  /// <param name="position">A zero-based index of the item to be reset.</param>
  public void ResetItem(int position);
}
