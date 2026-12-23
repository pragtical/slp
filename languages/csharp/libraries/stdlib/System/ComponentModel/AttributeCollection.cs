using System.ComponentModel;

/// <summary>Represents a collection of attributes.</summary>
public class AttributeCollection {

  /// <summary>Specifies an empty collection that you can use, rather than creating a new one. This field is read-only.</summary>
  public static AttributeCollection Empty;

  /// <summary>Gets the number of attributes.</summary>
  /// <returns>The number of attributes.</returns>
  public int Count { get; }

  /// <summary>Gets the attribute with the specified index number.</summary>
  /// <param name="index">The zero-based index of `System.ComponentModel.AttributeCollection`.</param>
  /// <returns>The `System.Attribute` with the specified index number.</returns>
  public Attribute Item { get; }

  /// <summary>Gets the attribute with the specified type.</summary>
  /// <param name="attributeType">The `System.Type` of the `System.Attribute` to get from the collection.</param>
  /// <returns>The `System.Attribute` with the specified type or, if the attribute does not exist, the default value for the attribute type.</returns>
  public Attribute Item { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.AttributeCollection` class.</summary>
  /// <param name="attributes">An array of type `System.Attribute` that provides the attributes for this collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributes` is `null`.</exception>
  public AttributeCollection(params Attribute[] attributes);

  /// <summary>Determines whether this collection of attributes has the specified attribute.</summary>
  /// <param name="attribute">An `System.Attribute` to find in the collection.</param>
  /// <returns>`true` if the collection contains the attribute or is the default attribute for the type of attribute; otherwise, `false`.</returns>
  public bool Contains(Attribute attribute);

  /// <summary>Determines whether this attribute collection contains all the specified attributes in the attribute array.</summary>
  /// <param name="attributes">An array of type `System.Attribute` to find in the collection.</param>
  /// <returns>`true` if the collection contains all the attributes; otherwise, `false`.</returns>
  public bool Contains(Attribute[] attributes);

  /// <summary>Copies the collection to an array, starting at the specified index.</summary>
  /// <param name="array">The `System.Array` to copy the collection to.</param>
  /// <param name="index">The index to start from.</param>
  public void CopyTo(Array array, int index);

  /// <summary>Creates a new `System.ComponentModel.AttributeCollection` from an existing `System.ComponentModel.AttributeCollection`.</summary>
  /// <param name="existing">An `System.ComponentModel.AttributeCollection` from which to create the copy.</param>
  /// <param name="newAttributes">An array of type `System.Attribute` that provides the attributes for this collection. Can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`existing` is `null`.</exception>
  /// <returns>A new `System.ComponentModel.AttributeCollection` that is a copy of `existing`.</returns>
  public static AttributeCollection FromExisting(AttributeCollection existing, params Attribute[] newAttributes);

  /// <summary>Gets an enumerator for this collection.</summary>
  /// <returns>An enumerator of type `System.Collections.IEnumerator`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Determines whether a specified attribute is the same as an attribute in the collection.</summary>
  /// <param name="attribute">An instance of `System.Attribute` to compare with the attributes in this collection.</param>
  /// <returns>`true` if the attribute is contained within the collection and has the same value as the attribute in the collection; otherwise, `false`.</returns>
  public bool Matches(Attribute attribute);

  /// <summary>Determines whether the attributes in the specified array are the same as the attributes in the collection.</summary>
  /// <param name="attributes">An array of `System.CodeDom.MemberAttributes` to compare with the attributes in this collection.</param>
  /// <returns>`true` if all the attributes in the array are contained in the collection and have the same values as the attributes in the collection; otherwise, `false`.</returns>
  public bool Matches(Attribute[] attributes);
}
