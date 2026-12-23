using Microsoft.VisualBasic;

/// <summary>A Visual Basic `Collection` is an ordered set of items that can be referred to as a unit.</summary>
public class Collection {

  /// <summary>Gets the number of elements in a collection.</summary>
  /// <returns>The number of elements in a collection.</returns>
  public int Count { get; }

  /// <summary>Gets a specific element of a `Collection` object either by position or by key.</summary>
  /// <param name="Index">A numeric expression that specifies the position of an element of the collection. `Index` must be a number from 1 through the value of the collection's `Microsoft.VisualBasic.Collection.Count` property. Or (B) An `Object` expression that specifies the position or key string of an element of the collection.</param>
  /// <returns>A specific element of a `Collection` object either by position or by key.</returns>
  public object Item { get; }

  /// <summary>Gets a specific element of a `Collection` object either by position or by key.</summary>
  /// <param name="Index">A numeric expression that specifies the position of an element of the collection. `Index` must be a number from 1 through the value of the collection's `Microsoft.VisualBasic.Collection.Count` property. Or (B) An `Object` expression that specifies the position or key string of an element of the collection.</param>
  /// <returns>A specific element of a `Collection` object either by position or by key.</returns>
  public object Item { get; }

  /// <summary>Gets a specific element of a `Collection` object either by position or by key.</summary>
  /// <param name="Key">A unique `String` expression that specifies a key string that can be used, instead of a positional index, to access an element of the collection. `Key` must correspond to the `Key` argument specified when the element was added to the collection.</param>
  /// <returns>A specific element of a `Collection` object either by position or by key.</returns>
  public object Item { get; }

  /// <summary>Creates and returns a new Visual Basic `Microsoft.VisualBasic.Collection` object.</summary>
  public Collection();

  /// <summary>Adds an element to a `Collection` object.</summary>
  /// <param name="Item">Required. An object of any type that specifies the element to add to the collection.</param>
  /// <param name="Key">Optional. A unique `String` expression that specifies a key string that can be used instead of a positional index to access this new element in the collection.</param>
  /// <param name="Before">Optional. An expression that specifies a relative position in the collection. The element to be added is placed in the collection before the element identified by the `Before` argument. If `Before` is a numeric expression, it must be a number from 1 through the value of the collection's `Microsoft.VisualBasic.Collection.Count` property. If `Before` is a `String` expression, it must correspond to the key string specified when the element being referred to was added to the collection. You cannot specify both `Before` and `After`.</param>
  /// <param name="After">Optional. An expression that specifies a relative position in the collection. The element to be added is placed in the collection after the element identified by the `After` argument. If `After` is a numeric expression, it must be a number from 1 through the value of the collection's `Count` property. If `After` is a `String` expression, it must correspond to the key string specified when the element referred to was added to the collection. You cannot specify both `Before` and `After`.</param>
  public void Add(object Item, string Key = default, object Before = default, object After = default);

  /// <summary>Deletes all elements of a Visual Basic `Collection` object.</summary>
  public void Clear();

  /// <summary>Returns a value that indicates whether a Visual Basic `Collection` object contains an element with a specific key.</summary>
  /// <param name="Key">Required. A `String` expression that specifies the key for which to search the elements of the collection.</param>
  /// <returns>`true` if Visual Basic `Collection` object contains an element with a specific key; otherwise, `false`.</returns>
  public bool Contains(string Key);

  /// <summary>Returns an enumerator that iterates through the collection.</summary>
  /// <returns>An enumerator that can be used to iterate through the collection.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Removes an element from a `Collection` object.</summary>
  /// <param name="Index">A numeric expression that specifies the position of an element of the collection. `Index` must be a number from 1 through the value of the collection's `Microsoft.VisualBasic.Collection.Count` property.</param>
  public void Remove(int Index);

  /// <summary>Removes an element from a `Collection` object.</summary>
  /// <param name="Key">A unique `String` expression that specifies a key string that can be used, instead of a positional index, to access an element of the collection. `Key` must correspond to the `Key` argument specified when the element was added to the collection.</param>
  public void Remove(string Key);
}
