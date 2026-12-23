using System.Security.Principal;

/// <summary>Represents a collection of `System.Security.Principal.IdentityReference` objects and provides a means of converting sets of `System.Security.Principal.IdentityReference`-derived objects to `System.Security.Principal.IdentityReference`-derived types.</summary>
public class IdentityReferenceCollection {

  /// <summary>Gets the number of items in the `System.Security.Principal.IdentityReferenceCollection` collection.</summary>
  /// <returns>The number of `System.Security.Principal.IdentityReference` objects in the `System.Security.Principal.IdentityReferenceCollection` collection.</returns>
  public int Count { get; }

  /// <summary>Gets or sets the node at the specified index of the `System.Security.Principal.IdentityReferenceCollection` collection.</summary>
  /// <param name="index">The zero-based index in the `System.Security.Principal.IdentityReferenceCollection` collection.</param>
  /// <returns>The `System.Security.Principal.IdentityReference` at the specified index in the collection. If `index` is greater than or equal to the number of nodes in the collection, the return value is `null`.</returns>
  public IdentityReference Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Principal.IdentityReferenceCollection` class with zero items in the collection.</summary>
  public IdentityReferenceCollection();

  /// <summary>Initializes a new instance of the `System.Security.Principal.IdentityReferenceCollection` class by using the specified initial size.</summary>
  /// <param name="capacity">The initial number of items in the collection. The value of `capacity` is a hint only; it is not necessarily the maximum number of items created.</param>
  public IdentityReferenceCollection(int capacity);

  /// <summary>Adds an `System.Security.Principal.IdentityReference` object to the `System.Security.Principal.IdentityReferenceCollection` collection.</summary>
  /// <param name="identity">The `System.Security.Principal.IdentityReference` object to add to the collection.</param>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`.</exception>
  public void Add(IdentityReference identity);

  /// <summary>Clears all `System.Security.Principal.IdentityReference` objects from the `System.Security.Principal.IdentityReferenceCollection` collection.</summary>
  public void Clear();

  /// <summary>Indicates whether the `System.Security.Principal.IdentityReferenceCollection` collection contains the specified `System.Security.Principal.IdentityReference` object.</summary>
  /// <param name="identity">The `System.Security.Principal.IdentityReference` object to check for.</param>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`.</exception>
  /// <returns>`true` if the collection contains the specified object.</returns>
  public bool Contains(IdentityReference identity);

  /// <summary>Copies the `System.Security.Principal.IdentityReferenceCollection` collection to an `System.Security.Principal.IdentityReferenceCollection` array, starting at the specified index.</summary>
  /// <param name="array">An `System.Security.Principal.IdentityReferenceCollection` array object to which the `System.Security.Principal.IdentityReferenceCollection` collection is to be copied.</param>
  /// <param name="offset">The zero-based index in `array` where the `System.Security.Principal.IdentityReferenceCollection` collection is to be copied.</param>
  public void CopyTo(IdentityReference[] array, int offset);

  /// <summary>Gets an enumerator that can be used to iterate through the `System.Security.Principal.IdentityReferenceCollection` collection.</summary>
  /// <returns>An enumerator for the `System.Security.Principal.IdentityReferenceCollection` collection.</returns>
  public IEnumerator<IdentityReference> GetEnumerator();

  /// <summary>Removes the specified `System.Security.Principal.IdentityReference` object from the collection.</summary>
  /// <param name="identity">The `System.Security.Principal.IdentityReference` object to remove.</param>
  /// <exception cref="T:System.ArgumentNullException">`identity` is `null`.</exception>
  /// <returns>`true` if the specified object was removed from the collection.</returns>
  public bool Remove(IdentityReference identity);

  /// <summary>Converts the objects in the collection to the specified type. Calling this method is the same as calling `System.Security.Principal.IdentityReferenceCollection.Translate(System.Type,System.Boolean)` with the second parameter set to `false`, which means that exceptions will not be thrown for items that fail conversion.</summary>
  /// <param name="targetType">The type to which items in the collection are being converted.</param>
  /// <returns>A `System.Security.Principal.IdentityReferenceCollection` collection that represents the converted contents of the original collection.</returns>
  public IdentityReferenceCollection Translate(Type targetType);

  /// <summary>Converts the objects in the collection to the specified type and uses the specified fault tolerance to handle or ignore errors associated with a type not having a conversion mapping.</summary>
  /// <param name="targetType">The type to which items in the collection are being converted.</param>
  /// <param name="forceSuccess">A Boolean value that determines how conversion errors are handled. If `forceSuccess` is `true`, conversion errors due to a mapping not being found for the translation result in a failed conversion and exceptions being thrown. If `forceSuccess` is `false`, types that failed to convert due to a mapping not being found for the translation are copied without being converted into the collection being returned.</param>
  /// <returns>A `System.Security.Principal.IdentityReferenceCollection` collection that represents the converted contents of the original collection.</returns>
  public IdentityReferenceCollection Translate(Type targetType, bool forceSuccess);
}
