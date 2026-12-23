using System.Collections.ObjectModel;

/// <summary>Represents a dynamic data collection that provides notifications when items get added or removed, or when the whole list is refreshed.</summary>
public class ObservableCollection<T> : Collection<T> {

  /// <summary>Occurs when an item is added, removed, or moved, or the entire list is refreshed.</summary>
  public event NotifyCollectionChangedEventHandler CollectionChanged;

  /// <summary>Initializes a new instance of the `System.Collections.ObjectModel.ObservableCollection` class.</summary>
  public ObservableCollection();

  /// <summary>Initializes a new instance of the `System.Collections.ObjectModel.ObservableCollection` class that contains elements copied from the specified collection.</summary>
  /// <param name="collection">The collection from which the elements are copied.</param>
  /// <exception cref="T:System.ArgumentNullException">The `collection` parameter cannot be `null`.</exception>
  public ObservableCollection(IEnumerable<T> collection);

  /// <summary>Initializes a new instance of the `System.Collections.ObjectModel.ObservableCollection` class that contains elements copied from the specified list.</summary>
  /// <param name="list">The list from which the elements are copied.</param>
  /// <exception cref="T:System.ArgumentNullException">The `list` parameter cannot be `null`.</exception>
  public ObservableCollection(List<T> list);

  /// <summary>Moves the item at the specified index to a new location in the collection.</summary>
  /// <param name="oldIndex">The zero-based index specifying the location of the item to be moved.</param>
  /// <param name="newIndex">The zero-based index specifying the new location of the item.</param>
  public void Move(int oldIndex, int newIndex);
}
