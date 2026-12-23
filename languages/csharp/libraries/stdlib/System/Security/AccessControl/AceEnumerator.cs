using System.Security.AccessControl;

/// <summary>Provides the ability to iterate through the access control entries (ACEs) in an access control list (ACL).</summary>
public class AceEnumerator {

  /// <summary>Gets the current element in the `System.Security.AccessControl.GenericAce` collection. This property gets the type-friendly version of the object.</summary>
  /// <returns>The current element in the `System.Security.AccessControl.GenericAce` collection.</returns>
  public GenericAce Current { get; }

  /// <summary>Advances the enumerator to the next element of the `System.Security.AccessControl.GenericAce` collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  /// <returns>`true` if the enumerator was successfully advanced to the next element; `false` if the enumerator has passed the end of the collection.</returns>
  public bool MoveNext();

  /// <summary>Sets the enumerator to its initial position, which is before the first element in the `System.Security.AccessControl.GenericAce` collection.</summary>
  /// <exception cref="T:System.InvalidOperationException">The collection was modified after the enumerator was created.</exception>
  public void Reset();
}
