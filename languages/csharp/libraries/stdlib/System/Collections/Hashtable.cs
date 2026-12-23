using System.Collections;

/// <summary>Represents a collection of key/value pairs that are organized based on the hash code of the key.</summary>
public class Hashtable {

  /// <summary>Gets the number of key/value pairs contained in the `System.Collections.Hashtable`.</summary>
  /// <returns>The number of key/value pairs contained in the `System.Collections.Hashtable`.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Hashtable` has a fixed size.</summary>
  /// <returns>`true` if the `System.Collections.Hashtable` has a fixed size; otherwise, `false`. The default is `false`.</returns>
  public bool IsFixedSize { get; }

  /// <summary>Gets a value indicating whether the `System.Collections.Hashtable` is read-only.</summary>
  /// <returns>`true` if the `System.Collections.Hashtable` is read-only; otherwise, `false`. The default is `false`.</returns>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value indicating whether access to the `System.Collections.Hashtable` is synchronized (thread safe).</summary>
  /// <returns>`true` if access to the `System.Collections.Hashtable` is synchronized (thread safe); otherwise, `false`. The default is `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets or sets the value associated with the specified key.</summary>
  /// <param name="key">The key whose value to get or set.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The property is set and the `System.Collections.Hashtable` is read-only. -or- The property is set, `key` does not exist in the collection, and the `System.Collections.Hashtable` has a fixed size.</exception>
  /// <returns>The value associated with the specified key. If the specified key is not found, attempting to get it returns `null`, and attempting to set it creates a new element using the specified key.</returns>
  public object Item { get; set; }

  /// <summary>Gets an `System.Collections.ICollection` containing the keys in the `System.Collections.Hashtable`.</summary>
  /// <returns>An `System.Collections.ICollection` containing the keys in the `System.Collections.Hashtable`.</returns>
  public ICollection Keys { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Collections.Hashtable`.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Collections.Hashtable`.</returns>
  public object SyncRoot { get; }

  /// <summary>Gets an `System.Collections.ICollection` containing the values in the `System.Collections.Hashtable`.</summary>
  /// <returns>An `System.Collections.ICollection` containing the values in the `System.Collections.Hashtable`.</returns>
  public ICollection Values { get; }

  /// <summary>Initializes a new, empty instance of the `System.Collections.Hashtable` class using the default initial capacity, load factor, hash code provider, and comparer.</summary>
  public Hashtable();

  /// <summary>Initializes a new instance of the `System.Collections.Hashtable` class by copying the elements from the specified dictionary to the new `System.Collections.Hashtable` object. The new `System.Collections.Hashtable` object has an initial capacity equal to the number of elements copied, and uses the default load factor, hash code provider, and comparer.</summary>
  /// <param name="d">The `System.Collections.IDictionary` object to copy to a new `System.Collections.Hashtable` object.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  public Hashtable(IDictionary d);

  /// <summary>Initializes a new instance of the `System.Collections.Hashtable` class by copying the elements from the specified dictionary to a new `System.Collections.Hashtable` object. The new `System.Collections.Hashtable` object has an initial capacity equal to the number of elements copied, and uses the default load factor and the specified `System.Collections.IEqualityComparer` object.</summary>
  /// <param name="d">The `System.Collections.IDictionary` object to copy to a new `System.Collections.Hashtable` object.</param>
  /// <param name="equalityComparer">The `System.Collections.IEqualityComparer` object that defines the hash code provider and the comparer to use with the `System.Collections.Hashtable`. -or- `null` to use the default hash code provider and the default comparer. The default hash code provider is each key's implementation of `System.Object.GetHashCode` and the default comparer is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  public Hashtable(IDictionary d, IEqualityComparer equalityComparer);

  /// <summary>Initializes a new instance of the `System.Collections.Hashtable` class by copying the elements from the specified dictionary to the new `System.Collections.Hashtable` object. The new `System.Collections.Hashtable` object has an initial capacity equal to the number of elements copied, and uses the default load factor, and the specified hash code provider and comparer. This API is obsolete. For an alternative, see `System.Collections.Hashtable.#ctor(System.Collections.IDictionary,System.Collections.IEqualityComparer)`.</summary>
  /// <param name="d">The `System.Collections.IDictionary` object to copy to a new `System.Collections.Hashtable` object.</param>
  /// <param name="hcp">The `System.Collections.IHashCodeProvider` object that supplies the hash codes for all keys in the `System.Collections.Hashtable`. -or- `null` to use the default hash code provider, which is each key's implementation of `System.Object.GetHashCode`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` object to use to determine whether two keys are equal. -or- `null` to use the default comparer, which is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  public Hashtable(IDictionary d, IHashCodeProvider hcp, IComparer comparer);

  /// <summary>Initializes a new instance of the `System.Collections.Hashtable` class by copying the elements from the specified dictionary to the new `System.Collections.Hashtable` object. The new `System.Collections.Hashtable` object has an initial capacity equal to the number of elements copied, and uses the specified load factor, and the default hash code provider and comparer.</summary>
  /// <param name="d">The `System.Collections.IDictionary` object to copy to a new `System.Collections.Hashtable` object.</param>
  /// <param name="loadFactor">A number in the range from 0.1 through 1.0 that is multiplied by the default value that provides the best performance. The result is the maximum ratio of elements to buckets.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`loadFactor` is less than 0.1. -or- `loadFactor` is greater than 1.0.</exception>
  public Hashtable(IDictionary d, float loadFactor);

  /// <summary>Initializes a new instance of the `System.Collections.Hashtable` class by copying the elements from the specified dictionary to the new `System.Collections.Hashtable` object. The new `System.Collections.Hashtable` object has an initial capacity equal to the number of elements copied, and uses the specified load factor and `System.Collections.IEqualityComparer` object.</summary>
  /// <param name="d">The `System.Collections.IDictionary` object to copy to a new `System.Collections.Hashtable` object.</param>
  /// <param name="loadFactor">A number in the range from 0.1 through 1.0 that is multiplied by the default value that provides the best performance. The result is the maximum ratio of elements to buckets.</param>
  /// <param name="equalityComparer">The `System.Collections.IEqualityComparer` object that defines the hash code provider and the comparer to use with the `System.Collections.Hashtable`. -or- `null` to use the default hash code provider and the default comparer. The default hash code provider is each key's implementation of `System.Object.GetHashCode` and the default comparer is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`loadFactor` is less than 0.1. -or- `loadFactor` is greater than 1.0.</exception>
  public Hashtable(IDictionary d, float loadFactor, IEqualityComparer equalityComparer);

  /// <summary>Initializes a new instance of the `System.Collections.Hashtable` class by copying the elements from the specified dictionary to the new `System.Collections.Hashtable` object. The new `System.Collections.Hashtable` object has an initial capacity equal to the number of elements copied, and uses the specified load factor, hash code provider, and comparer.</summary>
  /// <param name="d">The `System.Collections.IDictionary` object to copy to a new `System.Collections.Hashtable` object.</param>
  /// <param name="loadFactor">A number in the range from 0.1 through 1.0 that is multiplied by the default value that provides the best performance. The result is the maximum ratio of elements to buckets.</param>
  /// <param name="hcp">The `System.Collections.IHashCodeProvider` object that supplies the hash codes for all keys in the `System.Collections.Hashtable`. -or- `null` to use the default hash code provider, which is each key's implementation of `System.Object.GetHashCode`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` object to use to determine whether two keys are equal. -or- `null` to use the default comparer, which is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  /// <exception cref="T:System.ArgumentNullException">`d` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`loadFactor` is less than 0.1. -or- `loadFactor` is greater than 1.0.</exception>
  public Hashtable(IDictionary d, float loadFactor, IHashCodeProvider hcp, IComparer comparer);

  /// <summary>Initializes a new, empty instance of the `System.Collections.Hashtable` class using the default initial capacity and load factor, and the specified `System.Collections.IEqualityComparer` object.</summary>
  /// <param name="equalityComparer">The `System.Collections.IEqualityComparer` object that defines the hash code provider and the comparer to use with the `System.Collections.Hashtable` object. -or- `null` to use the default hash code provider and the default comparer. The default hash code provider is each key's implementation of `System.Object.GetHashCode` and the default comparer is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  public Hashtable(IEqualityComparer equalityComparer);

  /// <summary>Initializes a new, empty instance of the `System.Collections.Hashtable` class using the default initial capacity and load factor, and the specified hash code provider and comparer.</summary>
  /// <param name="hcp">The `System.Collections.IHashCodeProvider` object that supplies the hash codes for all keys in the `System.Collections.Hashtable` object. -or- `null` to use the default hash code provider, which is each key's implementation of `System.Object.GetHashCode`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` object to use to determine whether two keys are equal. -or- `null` to use the default comparer, which is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  public Hashtable(IHashCodeProvider hcp, IComparer comparer);

  /// <summary>Initializes a new, empty instance of the `System.Collections.Hashtable` class using the specified initial capacity, and the default load factor, hash code provider, and comparer.</summary>
  /// <param name="capacity">The approximate number of elements that the `System.Collections.Hashtable` object can initially contain.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public Hashtable(int capacity);

  /// <summary>Initializes a new, empty instance of the `System.Collections.Hashtable` class using the specified initial capacity and `System.Collections.IEqualityComparer`, and the default load factor.</summary>
  /// <param name="capacity">The approximate number of elements that the `System.Collections.Hashtable` object can initially contain.</param>
  /// <param name="equalityComparer">The `System.Collections.IEqualityComparer` object that defines the hash code provider and the comparer to use with the `System.Collections.Hashtable`. -or- `null` to use the default hash code provider and the default comparer. The default hash code provider is each key's implementation of `System.Object.GetHashCode` and the default comparer is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public Hashtable(int capacity, IEqualityComparer equalityComparer);

  /// <summary>Initializes a new, empty instance of the `System.Collections.Hashtable` class using the specified initial capacity, hash code provider, comparer, and the default load factor.</summary>
  /// <param name="capacity">The approximate number of elements that the `System.Collections.Hashtable` object can initially contain.</param>
  /// <param name="hcp">The `System.Collections.IHashCodeProvider` object that supplies the hash codes for all keys in the `System.Collections.Hashtable`. -or- `null` to use the default hash code provider, which is each key's implementation of `System.Object.GetHashCode`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` object to use to determine whether two keys are equal. -or- `null` to use the default comparer, which is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero.</exception>
  public Hashtable(int capacity, IHashCodeProvider hcp, IComparer comparer);

  /// <summary>Initializes a new, empty instance of the `System.Collections.Hashtable` class using the specified initial capacity and load factor, and the default hash code provider and comparer.</summary>
  /// <param name="capacity">The approximate number of elements that the `System.Collections.Hashtable` object can initially contain.</param>
  /// <param name="loadFactor">A number in the range from 0.1 through 1.0 that is multiplied by the default value that provides the best performance. The result is the maximum ratio of elements to buckets.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero. -or- `loadFactor` is less than 0.1. -or- `loadFactor` is greater than 1.0.</exception>
  /// <exception cref="T:System.ArgumentException">`capacity` is causing an overflow.</exception>
  public Hashtable(int capacity, float loadFactor);

  /// <summary>Initializes a new, empty instance of the `System.Collections.Hashtable` class using the specified initial capacity, load factor, and `System.Collections.IEqualityComparer` object.</summary>
  /// <param name="capacity">The approximate number of elements that the `System.Collections.Hashtable` object can initially contain.</param>
  /// <param name="loadFactor">A number in the range from 0.1 through 1.0 that is multiplied by the default value that provides the best performance. The result is the maximum ratio of elements to buckets.</param>
  /// <param name="equalityComparer">The `System.Collections.IEqualityComparer` object that defines the hash code provider and the comparer to use with the `System.Collections.Hashtable`. -or- `null` to use the default hash code provider and the default comparer. The default hash code provider is each key's implementation of `System.Object.GetHashCode` and the default comparer is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero. -or- `loadFactor` is less than 0.1. -or- `loadFactor` is greater than 1.0.</exception>
  public Hashtable(int capacity, float loadFactor, IEqualityComparer equalityComparer);

  /// <summary>Initializes a new, empty instance of the `System.Collections.Hashtable` class using the specified initial capacity, load factor, hash code provider, and comparer.</summary>
  /// <param name="capacity">The approximate number of elements that the `System.Collections.Hashtable` object can initially contain.</param>
  /// <param name="loadFactor">A number in the range from 0.1 through 1.0 that is multiplied by the default value that provides the best performance. The result is the maximum ratio of elements to buckets.</param>
  /// <param name="hcp">The `System.Collections.IHashCodeProvider` object that supplies the hash codes for all keys in the `System.Collections.Hashtable`. -or- `null` to use the default hash code provider, which is each key's implementation of `System.Object.GetHashCode`.</param>
  /// <param name="comparer">The `System.Collections.IComparer` object to use to determine whether two keys are equal. -or- `null` to use the default comparer, which is each key's implementation of `System.Object.Equals(System.Object)`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero. -or- `loadFactor` is less than 0.1. -or- `loadFactor` is greater than 1.0.</exception>
  public Hashtable(int capacity, float loadFactor, IHashCodeProvider hcp, IComparer comparer);

  /// <summary>Adds an element with the specified key and value into the `System.Collections.Hashtable`.</summary>
  /// <param name="key">The key of the element to add.</param>
  /// <param name="value">The value of the element to add. The value can be `null`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">An element with the same key already exists in the `System.Collections.Hashtable`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Hashtable` is read-only. -or- The `System.Collections.Hashtable` has a fixed size.</exception>
  public void Add(object key, object value);

  /// <summary>Removes all elements from the `System.Collections.Hashtable`.</summary>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Hashtable` is read-only.</exception>
  public void Clear();

  /// <summary>Creates a shallow copy of the `System.Collections.Hashtable`.</summary>
  /// <returns>A shallow copy of the `System.Collections.Hashtable`.</returns>
  public object Clone();

  /// <summary>Determines whether the `System.Collections.Hashtable` contains a specific key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Hashtable`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Hashtable` contains an element with the specified key; otherwise, `false`.</returns>
  public bool Contains(object key);

  /// <summary>Determines whether the `System.Collections.Hashtable` contains a specific key.</summary>
  /// <param name="key">The key to locate in the `System.Collections.Hashtable`.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <returns>`true` if the `System.Collections.Hashtable` contains an element with the specified key; otherwise, `false`.</returns>
  public bool ContainsKey(object key);

  /// <summary>Determines whether the `System.Collections.Hashtable` contains a specific value.</summary>
  /// <param name="value">The value to locate in the `System.Collections.Hashtable`. The value can be `null`.</param>
  /// <returns>`true` if the `System.Collections.Hashtable` contains an element with the specified `value`; otherwise, `false`.</returns>
  public bool ContainsValue(object value);

  /// <summary>Copies the `System.Collections.Hashtable` elements to a one-dimensional `System.Array` instance at the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the `System.Collections.DictionaryEntry` objects copied from `System.Collections.Hashtable`. The `System.Array` must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentException">`array` is multidimensional. -or- The number of elements in the source `System.Collections.Hashtable` is greater than the available space from `arrayIndex` to the end of the destination `array`.</exception>
  /// <exception cref="T:System.InvalidCastException">The type of the source `System.Collections.Hashtable` cannot be cast automatically to the type of the destination `array`.</exception>
  public void CopyTo(Array array, int arrayIndex);

  /// <summary>Returns an `System.Collections.IDictionaryEnumerator` that iterates through the `System.Collections.Hashtable`.</summary>
  /// <returns>An `System.Collections.IDictionaryEnumerator` for the `System.Collections.Hashtable`.</returns>
  public IDictionaryEnumerator GetEnumerator();

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and returns the data needed to serialize the `System.Collections.Hashtable`.</summary>
  /// <param name="info">A `System.Runtime.Serialization.SerializationInfo` object containing the information required to serialize the `System.Collections.Hashtable`.</param>
  /// <param name="context">A `System.Runtime.Serialization.StreamingContext` object containing the source and destination of the serialized stream associated with the `System.Collections.Hashtable`.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Implements the `System.Runtime.Serialization.ISerializable` interface and raises the deserialization event when the deserialization is complete.</summary>
  /// <param name="sender">The source of the deserialization event.</param>
  /// <exception cref="T:System.Runtime.Serialization.SerializationException">The `System.Runtime.Serialization.SerializationInfo` object associated with the current `System.Collections.Hashtable` is invalid.</exception>
  public void OnDeserialization(object sender);

  /// <summary>Removes the element with the specified key from the `System.Collections.Hashtable`.</summary>
  /// <param name="key">The key of the element to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`key` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The `System.Collections.Hashtable` is read-only. -or- The `System.Collections.Hashtable` has a fixed size.</exception>
  public void Remove(object key);

  /// <summary>Returns a synchronized (thread-safe) wrapper for the `System.Collections.Hashtable`.</summary>
  /// <param name="table">The `System.Collections.Hashtable` to synchronize.</param>
  /// <exception cref="T:System.ArgumentNullException">`table` is `null`.</exception>
  /// <returns>A synchronized (thread-safe) wrapper for the `System.Collections.Hashtable`.</returns>
  public static Hashtable Synchronized(Hashtable table);
}
