using System.Xml.Schema;

/// <summary>A collection of `System.Xml.Schema.XmlSchemaObject`s.</summary>
public class XmlSchemaObjectCollection : CollectionBase {

  /// <summary>Gets the `System.Xml.Schema.XmlSchemaObject` at the specified index.</summary>
  /// <param name="index">The index of the `System.Xml.Schema.XmlSchemaObject`.</param>
  /// <returns>The `System.Xml.Schema.XmlSchemaObject` at the specified index.</returns>
  public XmlSchemaObject Item { get; set; }

  /// <summary>Initializes a new instance of the `XmlSchemaObjectCollection` class.</summary>
  public XmlSchemaObjectCollection();

  /// <summary>Initializes a new instance of the `XmlSchemaObjectCollection` class that takes an `System.Xml.Schema.XmlSchemaObject`.</summary>
  /// <param name="parent">The `System.Xml.Schema.XmlSchemaObject`.</param>
  public XmlSchemaObjectCollection(XmlSchemaObject parent);

  /// <summary>Adds an `System.Xml.Schema.XmlSchemaObject` to the `XmlSchemaObjectCollection`.</summary>
  /// <param name="item">The `System.Xml.Schema.XmlSchemaObject` to add to the collection.</param>
  /// <exception cref="T:System.InvalidCastException">The `System.Xml.Schema.XmlSchemaObject` parameter specified is not of type `System.Xml.Schema.XmlSchemaExternal` or its derived types `System.Xml.Schema.XmlSchemaImport`, `System.Xml.Schema.XmlSchemaInclude`, and `System.Xml.Schema.XmlSchemaRedefine`.</exception>
  /// <returns>The index at which the item has been added.</returns>
  public int Add(XmlSchemaObject item);

  /// <summary>Indicates if the specified `System.Xml.Schema.XmlSchemaObject` is in the `XmlSchemaObjectCollection`.</summary>
  /// <param name="item">The `System.Xml.Schema.XmlSchemaObject`.</param>
  /// <returns>`true` if the specified qualified name is in the collection; otherwise, returns `false`. If null is supplied, `false` is returned because there is no qualified name with a null name.</returns>
  public bool Contains(XmlSchemaObject item);

  /// <summary>Copies all the `System.Xml.Schema.XmlSchemaObject`s from the collection into the given array, starting at the given index.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the `XmlSchemaObjectCollection`. The array must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in the array at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is a null reference (`Nothing` in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multi-dimensional. -or- `index` is equal to or greater than the length of `array`. -or- The number of elements in the source `System.Xml.Schema.XmlSchemaObject` is greater than the available space from index to the end of the destination array.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Xml.Schema.XmlSchemaObject` cannot be cast automatically to the type of the destination array.</exception>
  public void CopyTo(XmlSchemaObject[] array, int index);

  /// <summary>Returns an enumerator for iterating through the `XmlSchemaObjects` contained in the `XmlSchemaObjectCollection`.</summary>
  /// <returns>The iterator returns `System.Xml.Schema.XmlSchemaObjectEnumerator`.</returns>
  public XmlSchemaObjectEnumerator GetEnumerator();

  /// <summary>Gets the collection index corresponding to the specified `System.Xml.Schema.XmlSchemaObject`.</summary>
  /// <param name="item">The `System.Xml.Schema.XmlSchemaObject` whose index you want to return.</param>
  /// <returns>The index corresponding to the specified `System.Xml.Schema.XmlSchemaObject`.</returns>
  public int IndexOf(XmlSchemaObject item);

  /// <summary>Inserts an `System.Xml.Schema.XmlSchemaObject` to the `XmlSchemaObjectCollection`.</summary>
  /// <param name="index">The zero-based index at which an item should be inserted.</param>
  /// <param name="item">The `System.Xml.Schema.XmlSchemaObject` to insert.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is less than zero. -or- `index` is greater than `Count`.</exception>
  public void Insert(int index, XmlSchemaObject item);

  /// <summary>Removes an `System.Xml.Schema.XmlSchemaObject` from the `XmlSchemaObjectCollection`.</summary>
  /// <param name="item">The `System.Xml.Schema.XmlSchemaObject` to remove.</param>
  public void Remove(XmlSchemaObject item);
}
