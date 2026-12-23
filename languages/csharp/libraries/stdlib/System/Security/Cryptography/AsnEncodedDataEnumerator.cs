using System.Security.Cryptography;

/// <summary>Provides the ability to navigate through an `System.Security.Cryptography.AsnEncodedDataCollection` object. This class cannot be inherited.</summary>
public class AsnEncodedDataEnumerator {

  /// <summary>Gets the current `System.Security.Cryptography.AsnEncodedData` object in an `System.Security.Cryptography.AsnEncodedDataCollection` object.</summary>
  /// <returns>The current `System.Security.Cryptography.AsnEncodedData` object in the collection.</returns>
  public AsnEncodedData Current { get; }

  /// <summary>Advances to the next `System.Security.Cryptography.AsnEncodedData` object in an `System.Security.Cryptography.AsnEncodedDataCollection` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  /// <returns>`true`, if the enumerator was successfully advanced to the next element; `false`, if the enumerator has passed the end of the collection.</returns>
  public bool MoveNext();

  /// <summary>Sets an enumerator to its initial position.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  public void Reset();
}
