using System.Xml.Serialization;

/// <summary>Represents a collection of `System.Xml.Serialization.XmlElementAttribute` objects used by the `System.Xml.Serialization.XmlSerializer` to override the default way it serializes a class.</summary>
public class XmlElementAttributes : CollectionBase {

  /// <summary>Gets or sets the element at the specified index.</summary>
  /// <param name="index">The zero-based index of the element to get or set.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is not a valid index in the `System.Xml.Serialization.XmlElementAttributes`.</exception>
  /// <exception cref="T:System.NotSupportedException">The property is set and the `System.Xml.Serialization.XmlElementAttributes` is read-only.</exception>
  /// <returns>The element at the specified index.</returns>
  public XmlElementAttribute Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlElementAttributes` class.</summary>
  public XmlElementAttributes();

  /// <summary>Adds an `System.Xml.Serialization.XmlElementAttribute` to the collection.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlElementAttribute` to add.</param>
  /// <returns>The zero-based index of the newly added item.</returns>
  public int Add(XmlElementAttribute attribute);

  /// <summary>Determines whether the collection contains the specified object.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlElementAttribute` to look for.</param>
  /// <returns>`true` if the object exists in the collection; otherwise, `false`.</returns>
  public bool Contains(XmlElementAttribute attribute);

  /// <summary>Copies the `System.Xml.Serialization.XmlElementAttributes`, or a portion of it to a one-dimensional array.</summary>
  /// <param name="array">The `System.Xml.Serialization.XmlElementAttribute` array to hold the copied elements.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  public void CopyTo(XmlElementAttribute[] array, int index);

  /// <summary>Gets the index of the specified `System.Xml.Serialization.XmlElementAttribute`.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlElementAttribute` whose index is being retrieved.</param>
  /// <returns>The zero-based index of the `System.Xml.Serialization.XmlElementAttribute`.</returns>
  public int IndexOf(XmlElementAttribute attribute);

  /// <summary>Inserts an `System.Xml.Serialization.XmlElementAttribute` into the collection.</summary>
  /// <param name="index">The zero-based index where the member is inserted.</param>
  /// <param name="attribute">The `System.Xml.Serialization.XmlElementAttribute` to insert.</param>
  public void Insert(int index, XmlElementAttribute attribute);

  /// <summary>Removes the specified object from the collection.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlElementAttribute` to remove from the collection.</param>
  public void Remove(XmlElementAttribute attribute);
}
