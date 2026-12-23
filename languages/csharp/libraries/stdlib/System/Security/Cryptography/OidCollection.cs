using System.Security.Cryptography;

/// <summary>Represents a collection of `System.Security.Cryptography.Oid` objects. This class cannot be inherited.</summary>
public class OidCollection {

  /// <summary>Gets the number of `System.Security.Cryptography.Oid` objects in a collection.</summary>
  /// <returns>The number of `System.Security.Cryptography.Oid` objects in a collection.</returns>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether access to the `System.Security.Cryptography.OidCollection` object is thread safe.</summary>
  /// <returns>`false` in all cases.</returns>
  public bool IsSynchronized { get; }

  /// <summary>Gets an `System.Security.Cryptography.Oid` object from the `System.Security.Cryptography.OidCollection` object.</summary>
  /// <param name="index">The location of the `System.Security.Cryptography.Oid` object in the collection.</param>
  /// <returns>An `System.Security.Cryptography.Oid` object.</returns>
  public Oid Item { get; }

  /// <summary>Gets the first `System.Security.Cryptography.Oid` object that contains a value of the `System.Security.Cryptography.Oid.Value` property or a value of the `System.Security.Cryptography.Oid.FriendlyName` property that matches the specified string value from the `System.Security.Cryptography.OidCollection` object.</summary>
  /// <param name="oid">A string that represents a `System.Security.Cryptography.Oid.Value` property or a `System.Security.Cryptography.Oid.FriendlyName` property.</param>
  /// <returns>An `System.Security.Cryptography.Oid` object.</returns>
  public Oid Item { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Security.Cryptography.OidCollection` object.</summary>
  /// <returns>An object that can be used to synchronize access to the `System.Security.Cryptography.OidCollection` object.</returns>
  public object SyncRoot { get; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.OidCollection` class.</summary>
  public OidCollection();

  /// <summary>Adds an `System.Security.Cryptography.Oid` object to the `System.Security.Cryptography.OidCollection` object.</summary>
  /// <param name="oid">The `System.Security.Cryptography.Oid` object to add to the collection.</param>
  /// <returns>The index of the added `System.Security.Cryptography.Oid` object.</returns>
  public int Add(Oid oid);

  /// <summary>Copies the `System.Security.Cryptography.OidCollection` object into an array.</summary>
  /// <param name="array">The array to copy the `System.Security.Cryptography.OidCollection` object into.</param>
  /// <param name="index">The location where the copy operation starts.</param>
  public void CopyTo(Oid[] array, int index);

  /// <summary>Returns an `System.Security.Cryptography.OidEnumerator` object that can be used to navigate the `System.Security.Cryptography.OidCollection` object.</summary>
  /// <returns>An `System.Security.Cryptography.OidEnumerator` object.</returns>
  public OidEnumerator GetEnumerator();
}
