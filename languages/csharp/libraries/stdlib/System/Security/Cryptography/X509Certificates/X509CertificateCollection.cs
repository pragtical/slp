using System.Security.Cryptography.X509Certificates;

/// <summary>Defines a collection that stores `System.Security.Cryptography.X509Certificates.X509Certificate` objects.</summary>
public class X509CertificateCollection : CollectionBase {

  /// <summary>Gets or sets the entry at the specified index of the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  /// <param name="index">The zero-based index of the entry to locate in the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `index` parameter is outside the valid range of indexes for the collection.</exception>
  /// <returns>The `System.Security.Cryptography.X509Certificates.X509Certificate` at the specified index of the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</returns>
  public X509Certificate Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509CertificateCollection` class.</summary>
  public X509CertificateCollection();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509CertificateCollection` class from another `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  /// <param name="value">The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` with which to initialize the new object.</param>
  public X509CertificateCollection(X509CertificateCollection value);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509CertificateCollection` class from an array of `System.Security.Cryptography.X509Certificates.X509Certificate` objects.</summary>
  /// <param name="value">The array of `System.Security.Cryptography.X509Certificates.X509Certificate` objects with which to initialize the new object.</param>
  public X509CertificateCollection(X509Certificate[] value);

  /// <summary>Adds an `System.Security.Cryptography.X509Certificates.X509Certificate` with the specified value to the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  /// <param name="value">The `System.Security.Cryptography.X509Certificates.X509Certificate` to add to the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</param>
  /// <returns>The index into the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection` at which the new `System.Security.Cryptography.X509Certificates.X509Certificate` was inserted.</returns>
  public int Add(X509Certificate value);

  /// <summary>Copies the elements of the specified `System.Security.Cryptography.X509Certificates.X509CertificateCollection` to the end of the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  /// <param name="value">The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` containing the objects to add to the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  public void AddRange(X509CertificateCollection value);

  /// <summary>Copies the elements of an array of type `System.Security.Cryptography.X509Certificates.X509Certificate` to the end of the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  /// <param name="value">The array of type `System.Security.Cryptography.X509Certificates.X509Certificate` containing the objects to add to the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</param>
  /// <exception cref="T:System.ArgumentNullException">The `value` parameter is `null`.</exception>
  public void AddRange(X509Certificate[] value);

  /// <summary>Gets a value indicating whether the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection` contains the specified `System.Security.Cryptography.X509Certificates.X509Certificate`.</summary>
  /// <param name="value">The `System.Security.Cryptography.X509Certificates.X509Certificate` to locate.</param>
  /// <returns>`true` if the `System.Security.Cryptography.X509Certificates.X509Certificate` is contained in this collection; otherwise, `false`.</returns>
  public bool Contains(X509Certificate value);

  /// <summary>Copies the `System.Security.Cryptography.X509Certificates.X509Certificate` values in the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection` to a one-dimensional `System.Array` instance at the specified index.</summary>
  /// <param name="array">The one-dimensional `System.Array` that is the destination of the values copied from `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</param>
  /// <param name="index">The index into `array` to begin copying.</param>
  /// <exception cref="T:System.ArgumentException">The `array` parameter is multidimensional. -or- The number of elements in the `System.Security.Cryptography.X509Certificates.X509CertificateCollection` is greater than the available space between `index` and the end of `array`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `array` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `index` parameter is less than the `array` parameter's lower bound.</exception>
  public void CopyTo(X509Certificate[] array, int index);

  /// <summary>Returns an enumerator that can iterate through the `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  /// <returns>An enumerator of the subelements of `System.Security.Cryptography.X509Certificates.X509CertificateCollection` you can use to iterate through the collection.</returns>
  public X509CertificateEnumerator GetEnumerator();

  /// <summary>Builds a hash value based on all values contained in the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  /// <returns>A hash value based on all values contained in the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</returns>
  public int GetHashCode();

  /// <summary>Returns the index of the specified `System.Security.Cryptography.X509Certificates.X509Certificate` in the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  /// <param name="value">The `System.Security.Cryptography.X509Certificates.X509Certificate` to locate.</param>
  /// <returns>The index of the `System.Security.Cryptography.X509Certificates.X509Certificate` specified by the `value` parameter in the `System.Security.Cryptography.X509Certificates.X509CertificateCollection`, if found; otherwise, -1.</returns>
  public int IndexOf(X509Certificate value);

  /// <summary>Inserts a `System.Security.Cryptography.X509Certificates.X509Certificate` into the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection` at the specified index.</summary>
  /// <param name="index">The zero-based index where `value` should be inserted.</param>
  /// <param name="value">The `System.Security.Cryptography.X509Certificates.X509Certificate` to insert.</param>
  public void Insert(int index, X509Certificate value);

  /// <summary>Removes a specific `System.Security.Cryptography.X509Certificates.X509Certificate` from the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  /// <param name="value">The `System.Security.Cryptography.X509Certificates.X509Certificate` to remove from the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</param>
  /// <exception cref="T:System.ArgumentException">The `System.Security.Cryptography.X509Certificates.X509Certificate` specified by the `value` parameter is not found in the current `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</exception>
  public void Remove(X509Certificate value);

  /// <summary>Enumerates the `System.Security.Cryptography.X509Certificates.X509Certificate` objects in an `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
  public class X509CertificateEnumerator {

    /// <summary>Gets the current `System.Security.Cryptography.X509Certificates.X509Certificate` in the `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
    /// <exception cref="T:System.InvalidOperationException">The enumerator is positioned before the first element of the collection or after the last element.</exception>
    /// <returns>The current `System.Security.Cryptography.X509Certificates.X509Certificate` in the `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</returns>
    public X509Certificate Current { get; }

    /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509CertificateCollection.X509CertificateEnumerator` class for the specified `System.Security.Cryptography.X509Certificates.X509CertificateCollection`.</summary>
    /// <param name="mappings">The `System.Security.Cryptography.X509Certificates.X509CertificateCollection` to enumerate.</param>
    public X509CertificateEnumerator(X509CertificateCollection mappings);

    /// <summary>Advances the enumerator to the next element of the collection.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was instantiated.</exception>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();

    /// <summary>Sets the enumerator to its initial position, which is before the first element in the collection.</summary>
    /// <exception cref="T:System.InvalidOperationException">The collection is modified after the enumerator is instantiated.</exception>
    public void Reset();
  }
}
