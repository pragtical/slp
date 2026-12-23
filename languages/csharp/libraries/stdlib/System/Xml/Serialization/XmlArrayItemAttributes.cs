using System.Xml.Serialization;

/// <summary>Represents a collection of `System.Xml.Serialization.XmlArrayItemAttribute` objects.</summary>
public class XmlArrayItemAttributes : CollectionBase {

  /// <summary>Gets or sets the item at the specified index.</summary>
  /// <param name="index">The zero-based index of the collection member to get or set.</param>
  /// <returns>The `System.Xml.Serialization.XmlArrayItemAttribute` at the specified index.</returns>
  public XmlArrayItemAttribute Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlArrayItemAttributes` class.</summary>
  public XmlArrayItemAttributes();

  /// <summary>Adds an `System.Xml.Serialization.XmlArrayItemAttribute` to the collection.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlArrayItemAttribute` to add to the collection.</param>
  /// <returns>The index of the added item.</returns>
  public int Add(XmlArrayItemAttribute attribute);

  /// <summary>Determines whether the collection contains the specified `System.Xml.Serialization.XmlArrayItemAttribute`.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlArrayItemAttribute` to check for.</param>
  /// <returns>`true` if the collection contains the specified `System.Xml.Serialization.XmlArrayItemAttribute`; otherwise, `false`.</returns>
  public bool Contains(XmlArrayItemAttribute attribute);

  /// <summary>Copies an `System.Xml.Serialization.XmlArrayItemAttribute` array to the collection, starting at a specified target index.</summary>
  /// <param name="array">The array of `System.Xml.Serialization.XmlArrayItemAttribute` objects to copy to the collection.</param>
  /// <param name="index">The index at which the copied attributes begin.</param>
  public void CopyTo(XmlArrayItemAttribute[] array, int index);

  /// <summary>Returns the zero-based index of the first occurrence of the specified `System.Xml.Serialization.XmlArrayItemAttribute` in the collection or -1 if the attribute is not found in the collection.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlArrayItemAttribute` to locate in the collection.</param>
  /// <returns>The first index of the `System.Xml.Serialization.XmlArrayItemAttribute` in the collection or -1 if the attribute is not found in the collection.</returns>
  public int IndexOf(XmlArrayItemAttribute attribute);

  /// <summary>Inserts an `System.Xml.Serialization.XmlArrayItemAttribute` into the collection at the specified index.</summary>
  /// <param name="index">The index at which the attribute is inserted.</param>
  /// <param name="attribute">The `System.Xml.Serialization.XmlArrayItemAttribute` to insert.</param>
  public void Insert(int index, XmlArrayItemAttribute attribute);

  /// <summary>Removes an `System.Xml.Serialization.XmlArrayItemAttribute` from the collection, if it is present.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlArrayItemAttribute` to remove.</param>
  public void Remove(XmlArrayItemAttribute attribute);
}
