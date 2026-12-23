using System.Collections.Specialized;

/// <summary>Provides the `abstract` base class for a collection of associated `System.String` keys and `System.Object` values that can be accessed either with the key or with the index.</summary>
public class NameObjectCollectionBase {

  /// <summary>Gets the number of key/value pairs contained in the `System.Collections.Specialized.NameObjectCollectionBase` instance.</summary>
  /// <returns>The number of key/value pairs contained in the `System.Collections.Specialized.NameObjectCollectionBase` instance.</returns>
  public int Count { get; }

  /// <summary>Gets a `System.Collections.Specialized.NameObjectCollectionBase.KeysCollection` instance that contains all the keys in the `System.Collections.Specialized.NameObjectCollectionBase` instance.</summary>
  /// <returns>A `System.Collections.Specialized.NameObjectCollectionBase.KeysCollection` instance that contains all the keys in the `System.Collections.Specialized.NameObjectCollectionBase` instance.</returns>
  public KeysCollection Keys { get; }

  /// <summary>Returns an enumerator that iterates through the `System.Collections.Specialized.NameObjectCollectionBase`.</summary>
  /// <returns>An `System.Collections.IEnumerator` for the `System.Collections.Specialized.NameObjectCollectionBase` instance.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and returns the data needed to serialize the `System.Collections.Specialized.NameObjectCollectionBase` instance.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object that contains the information required to serialize the `System.Collections.Specialized.NameObjectCollectionBase` instance.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` object that contains the source and destination of the serialized stream associated with the `System.Collections.Specialized.NameObjectCollectionBase` instance.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and raises the deserialization event when the deserialization is complete.</summary>
  /// <param name="sender">The source of the deserialization event.</param>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `System.Runtime.Serialization.SerializationInfo` object associated with the current `System.Collections.Specialized.NameObjectCollectionBase` instance is invalid.</exception>
  public void OnDeserialization(object sender);

  /// <summary>Represents a collection of the `System.String` keys of a collection.</summary>
  public class KeysCollection {

    /// <summary>Gets the number of keys in the `System.Collections.Specialized.NameObjectCollectionBase.KeysCollection`.</summary>
    /// <returns>The number of keys in the `System.Collections.Specialized.NameObjectCollectionBase.KeysCollection`.</returns>
    public int Count { get; }

    /// <summary>Gets the entry at the specified index of the collection.</summary>
    /// <param name="index">The zero-based index of the entry to locate in the collection.</param>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the valid range of indexes for the collection.</exception>
    /// <returns>The `System.String` key of the entry at the specified index of the collection.</returns>
    public string Item { get; }

    /// <summary>Gets the key at the specified index of the collection.</summary>
    /// <param name="index">The zero-based index of the key to get from the collection.</param>
    /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is outside the valid range of indexes for the collection.</exception>
    /// <returns>A `System.String` that contains the key at the specified index of the collection.</returns>
    public string Get(int index);

    /// <summary>Returns an enumerator that iterates through the `System.Collections.Specialized.NameObjectCollectionBase.KeysCollection`.</summary>
    /// <returns>An `System.Collections.IEnumerator` for the `System.Collections.Specialized.NameObjectCollectionBase.KeysCollection`.</returns>
    public IEnumerator GetEnumerator();
  }
}
