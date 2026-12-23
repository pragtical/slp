using System.Security.Cryptography;

/// <summary>Represents a collection of `System.Security.Cryptography.AsnEncodedData` objects. This class cannot be inherited.</summary>
public class AsnEncodedDataCollection {

  /// <summary>Gets the number of `System.Security.Cryptography.AsnEncodedData` objects in a collection.</summary>
  /// <returns>The number of `System.Security.Cryptography.AsnEncodedData` objects.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether access to the `System.Security.Cryptography.AsnEncodedDataCollection` object is thread safe.</summary>
  /// <returns>`false` in all cases.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets an `System.Security.Cryptography.AsnEncodedData` object from the `System.Security.Cryptography.AsnEncodedDataCollection` object.</summary>
  /// <param name="index">The location in the collection.</param>
  /// <returns>An `System.Security.Cryptography.AsnEncodedData` object.</returns>
  public AsnEncodedData Item { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Security.Cryptography.AsnEncodedDataCollection` object.</summary>
  /// <returns>An object used to synchronize access to the `System.Security.Cryptography.AsnEncodedDataCollection` object.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AsnEncodedDataCollection` class.</summary>
  public AsnEncodedDataCollection();

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AsnEncodedDataCollection` class and adds an `System.Security.Cryptography.AsnEncodedData` object to the collection.</summary>
  /// <param name="asnEncodedData">The `System.Security.Cryptography.AsnEncodedData` object to add to the collection.</param>
  public AsnEncodedDataCollection(AsnEncodedData asnEncodedData);

  /// <summary>Adds an `System.Security.Cryptography.AsnEncodedData` object to the `System.Security.Cryptography.AsnEncodedDataCollection` object.</summary>
  /// <param name="asnEncodedData">The `System.Security.Cryptography.AsnEncodedData` object to add to the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`asnEncodedData` is `null`.</exception>
  /// <exception cref="T:System.Security.Cryptography.CryptographicException">Neither of the OIDs are `null` and the OIDs do not match. -or- One of the OIDs is `null` and the OIDs do not match.</exception>
  /// <returns>The index of the added `System.Security.Cryptography.AsnEncodedData` object.</returns>
  public int Add(AsnEncodedData asnEncodedData);

  /// <summary>Copies the `System.Security.Cryptography.AsnEncodedDataCollection` object into an array.</summary>
  /// <param name="array">The array that the `System.Security.Cryptography.AsnEncodedDataCollection` object is to be copied into.</param>
  /// <param name="index">The location where the copy operation starts.</param>
  public void CopyTo(AsnEncodedData[] array, int index);

  /// <summary>Returns an `System.Security.Cryptography.AsnEncodedDataEnumerator` object that can be used to navigate the `System.Security.Cryptography.AsnEncodedDataCollection` object.</summary>
  /// <returns>An `System.Security.Cryptography.AsnEncodedDataEnumerator` object.</returns>
  public AsnEncodedDataEnumerator GetEnumerator();

  /// <summary>Removes an `System.Security.Cryptography.AsnEncodedData` object from the `System.Security.Cryptography.AsnEncodedDataCollection` object.</summary>
  /// <param name="asnEncodedData">The `System.Security.Cryptography.AsnEncodedData` object to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`asnEncodedData` is `null`.</exception>
  public void Remove(AsnEncodedData asnEncodedData);
}
