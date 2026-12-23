using System.Security.Cryptography.X509Certificates;

/// <summary>Represents a collection of `System.Security.Cryptography.X509Certificates.X509ChainElement` objects. This class cannot be inherited.</summary>
public class X509ChainElementCollection {

  /// <summary>Gets the number of elements in the collection.</summary>
  /// <returns>An integer representing the number of elements in the collection.</returns>
  public int Count { get; }

  /// <summary>Gets a value indicating whether the collection of chain elements is synchronized.</summary>
  /// <returns>Always returns `false`.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets the `System.Security.Cryptography.X509Certificates.X509ChainElement` object at the specified index.</summary>
  /// <param name="index">An integer value.</param>
  /// <exception cref="T:System.InvalidOperationException">`index` is less than zero.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`index` is greater than or equal to the length of the collection.</exception>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509ChainElement` object.</returns>
  public X509ChainElement Item { get; }

  /// <summary>Gets an object that can be used to synchronize access to an `System.Security.Cryptography.X509Certificates.X509ChainElementCollection` object.</summary>
  /// <returns>A pointer reference to the current object.</returns>
  public object SyncRoot { get; }

  /// <summary>Copies an `System.Security.Cryptography.X509Certificates.X509ChainElementCollection` object into an array, starting at the specified index.</summary>
  /// <param name="array">An array of `System.Security.Cryptography.X509Certificates.X509ChainElement` objects.</param>
  /// <param name="index">An integer representing the index value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified `index` is less than zero, or greater than or equal to the length of the array.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`index` plus the current count is greater than the length of the array.</exception>
  public void CopyTo(X509ChainElement[] array, int index);

  /// <summary>Gets an `System.Security.Cryptography.X509Certificates.X509ChainElementEnumerator` object that can be used to navigate through a collection of chain elements.</summary>
  /// <returns>An `System.Security.Cryptography.X509Certificates.X509ChainElementEnumerator` object.</returns>
  public X509ChainElementEnumerator GetEnumerator();
}
