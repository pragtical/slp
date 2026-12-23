using System.ComponentModel;

/// <summary>Represents a collection of `System.ComponentModel.ListSortDescription` objects.</summary>
public class ListSortDescriptionCollection {

  /// <summary>Gets the number of items in the collection.</summary>
  /// <returns>The number of items in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the specified `System.ComponentModel.ListSortDescription`.</summary>
  /// <param name="index">The zero-based index of the `System.ComponentModel.ListSortDescription` to get or set in the collection.</param>
  /// <exception cref="T:System.InvalidOperationException">An item is set in the `System.ComponentModel.ListSortDescriptionCollection`, which is read-only.</exception>
  /// <returns>The `System.ComponentModel.ListSortDescription` with the specified index.</returns>
  public ListSortDescription Item { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.ListSortDescriptionCollection` class.</summary>
  public ListSortDescriptionCollection();

  /// <summary>Initializes a new instance of the `System.ComponentModel.ListSortDescriptionCollection` class with the specified array of `System.ComponentModel.ListSortDescription` objects.</summary>
  /// <param name="sorts">The array of `System.ComponentModel.ListSortDescription` objects to be contained in the collection.</param>
  public ListSortDescriptionCollection(ListSortDescription[] sorts);

  /// <summary>Determines if the `System.ComponentModel.ListSortDescriptionCollection` contains a specific value.</summary>
  /// <param name="value">The `System.Object` to locate in the collection.</param>
  /// <returns>`true` if the `System.Object` is found in the collection; otherwise, `false`.</returns>
  public bool Contains(object value);

  /// <summary>Copies the contents of the collection to the specified array, starting at the specified destination array index.</summary>
  /// <param name="array">The destination array for the items copied from the collection.</param>
  /// <param name="index">The index of the destination array at which copying begins.</param>
  public void CopyTo(Array array, int index);

  /// <summary>Returns the index of the specified item in the collection.</summary>
  /// <param name="value">The `System.Object` to locate in the collection.</param>
  /// <returns>The index of `value` if found in the list; otherwise, -1.</returns>
  public int IndexOf(object value);
}
