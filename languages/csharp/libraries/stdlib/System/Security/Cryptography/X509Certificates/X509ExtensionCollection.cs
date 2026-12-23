using System.Security.Cryptography.X509Certificates;

/// <summary>Represents a collection of `System.Security.Cryptography.X509Certificates.X509Extension` objects. This class cannot be inherited.</summary>
public class X509ExtensionCollection {

  /// <summary>Gets the number of `System.Security.Cryptography.X509Certificates.X509Extension` objects in a `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` object.</summary>
  /// <returns>An integer representing the number of `System.Security.Cryptography.X509Certificates.X509Extension` objects in the `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` object.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the collection is guaranteed to be thread safe.</summary>
  /// <returns>`true` if the collection is thread safe; otherwise, `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets the `System.Security.Cryptography.X509Certificates.X509Extension` object at the specified index.</summary>
  /// <param name="index">The location of the `System.Security.Cryptography.X509Certificates.X509Extension` object to retrieve.</param>
  /// <exception cref="T:System.InvalidOperationException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is equal to or greater than the length of the array.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Extension` object.</returns>
  public X509Extension Item { get; }

  /// <summary>Gets the first `System.Security.Cryptography.X509Certificates.X509Extension` object whose value or friendly name is specified by an object identifier (OID).</summary>
  /// <param name="oid">The object identifier (OID) of the extension to retrieve.</param>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509Extension` object.</returns>
  public X509Extension Item { get; }

  /// <summary>Gets an object that you can use to synchronize access to the `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` object.</summary>
  /// <returns>An object that you can use to synchronize access to the `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` object.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` class.</summary>
  public X509ExtensionCollection();

  /// <summary>Adds an `System.Security.Cryptography.X509Certificates.X509Extension` object to an `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` object.</summary>
  /// <param name="extension">An `System.Security.Cryptography.X509Certificates.X509Extension` object to add to the `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` object.</param>
  /// <exception cref="T:System.ArgumentNullException">The value of the `extension` parameter is `null`.</exception>
  /// <returns>The index at which the `extension` parameter was added.</returns>
  public int Add(X509Extension extension);

  /// <summary>Copies a collection into an array starting at the specified index.</summary>
  /// <param name="array">An array of `System.Security.Cryptography.X509Certificates.X509Extension` objects.</param>
  /// <param name="index">The location in the array at which copying starts.</param>
  /// <exception cref="T:System.ArgumentException">`index` is a zero-length string or contains an invalid value.</exception>
  /// <exception cref="T:System.ArgumentNullException">`index` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` specifies a value that is not in the range of the array.</exception>
  public void CopyTo(X509Extension[] array, int index);

  /// <summary>Returns an enumerator that can iterate through an `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` object.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509ExtensionEnumerator` object to use to iterate through the `System.Security.Cryptography.X509Certificates.X509ExtensionCollection` object.</returns>
  public X509ExtensionEnumerator GetEnumerator();
}
