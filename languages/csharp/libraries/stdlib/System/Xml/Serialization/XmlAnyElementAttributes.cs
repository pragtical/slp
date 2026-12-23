using System.Xml.Serialization;

/// <summary>Represents a collection of `System.Xml.Serialization.XmlAnyElementAttribute` objects.</summary>
public class XmlAnyElementAttributes : CollectionBase {

  /// <summary>Gets or sets the `System.Xml.Serialization.XmlAnyElementAttribute` at the specified index.</summary>
  /// <param name="index">The index of the `System.Xml.Serialization.XmlAnyElementAttribute`.</param>
  /// <returns>An `System.Xml.Serialization.XmlAnyElementAttribute` at the specified index.</returns>
  public XmlAnyElementAttribute Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.XmlAnyElementAttributes` class.</summary>
  public XmlAnyElementAttributes();

  /// <summary>Adds an `System.Xml.Serialization.XmlAnyElementAttribute` to the collection.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlAnyElementAttribute` to add.</param>
  /// <returns>The index of the newly added `System.Xml.Serialization.XmlAnyElementAttribute`.</returns>
  public int Add(XmlAnyElementAttribute attribute);

  /// <summary>Gets a value that indicates whether the specified `System.Xml.Serialization.XmlAnyElementAttribute` exists in the collection.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlAnyElementAttribute` you are interested in.</param>
  /// <returns>`true` if the `System.Xml.Serialization.XmlAnyElementAttribute` exists in the collection; otherwise, `false`.</returns>
  public bool Contains(XmlAnyElementAttribute attribute);

  /// <summary>Copies the entire collection to a compatible one-dimensional array of `System.Xml.Serialization.XmlElementAttribute` objects, starting at the specified index of the target array.</summary>
  /// <param name="array">The one-dimensional array of `System.Xml.Serialization.XmlElementAttribute` objects that is the destination of the elements copied from the collection. The array must have zero-based indexing.</param>
  /// <param name="index">The zero-based index in `array` at which copying begins.</param>
  public void CopyTo(XmlAnyElementAttribute[] array, int index);

  /// <summary>Gets the index of the specified `System.Xml.Serialization.XmlAnyElementAttribute`.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlAnyElementAttribute` whose index you want.</param>
  /// <returns>The index of the specified `System.Xml.Serialization.XmlAnyElementAttribute`.</returns>
  public int IndexOf(XmlAnyElementAttribute attribute);

  /// <summary>Inserts an `System.Xml.Serialization.XmlAnyElementAttribute` into the collection at the specified index.</summary>
  /// <param name="index">The index where the `System.Xml.Serialization.XmlAnyElementAttribute` is inserted.</param>
  /// <param name="attribute">The `System.Xml.Serialization.XmlAnyElementAttribute` to insert.</param>
  public void Insert(int index, XmlAnyElementAttribute attribute);

  /// <summary>Removes the specified `System.Xml.Serialization.XmlAnyElementAttribute` from the collection.</summary>
  /// <param name="attribute">The `System.Xml.Serialization.XmlAnyElementAttribute` to remove.</param>
  public void Remove(XmlAnyElementAttribute attribute);
}
