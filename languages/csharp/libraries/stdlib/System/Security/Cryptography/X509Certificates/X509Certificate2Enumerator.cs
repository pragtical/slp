using System.Security.Cryptography.X509Certificates;

/// <summary>Supports a simple iteration over a `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object. This class cannot be inherited.</summary>
public class X509Certificate2Enumerator {

  /// <summary>Gets the current element in the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator is positioned before the first element of the collection or after the last element.</exception>
  /// <returns>The current element in the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</returns>
  public X509Certificate2 Current { get; }

  /// <summary>Advances the enumerator to the next element in the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
  public bool MoveNext();

  /// <summary>Sets the enumerator to its initial position, which is before the first element in the `System.Security.Cryptography.X509Certificates.X509Certificate2Collection` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  public void Reset();
}
