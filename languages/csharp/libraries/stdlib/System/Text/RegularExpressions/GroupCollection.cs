using System.Text.RegularExpressions;

/// <summary>Returns the set of captured groups in a single match. The collection is immutable (read-only) and has no public constructor.</summary>
public class GroupCollection {

  /// <summary>Returns the number of groups in the collection.</summary>
  public int Count { get; }

  /// <summary>Gets a value that indicates whether the collection is read only.</summary>
  public bool IsReadOnly { get; }

  /// <summary>Gets a value that indicates whether access to the `System.Text.RegularExpressions.GroupCollection` is synchronized (thread-safe).</summary>
  public bool IsSynchronized { get; }

  /// <summary>Enables access to a member of the collection by integer index.</summary>
  /// <param name="groupnum">The zero-based index of the collection member to be retrieved.</param>
  public Group Item { get; }

  /// <summary>Enables access to a member of the collection by string index.</summary>
  /// <param name="groupname">The name of a capturing group.</param>
  public Group Item { get; }

  /// <summary>Gets a string enumeration that contains the name keys of the group collection.</summary>
  public IEnumerable<string> Keys { get; }

  /// <summary>Gets an object that can be used to synchronize access to the `System.Text.RegularExpressions.GroupCollection`.</summary>
  public object SyncRoot { get; }

  /// <summary>Gets a group enumeration with all the groups in the group collection.</summary>
  public IEnumerable<Group> Values { get; }

  /// <summary>Determines whether the group collection contains a captured group identified by the specified name.</summary>
  /// <param name="key">A string with the name of the captured group to locate.</param>
  /// <returns>`true` if the group collection contains a captured group identified by `key`; `false` otherwise.</returns>
  public bool ContainsKey(string key);

  /// <summary>Copies all the elements of the collection to the given array beginning at the given index.</summary>
  /// <param name="array">The array the collection is to be copied into.</param>
  /// <param name="arrayIndex">The position in the destination array where copying is to begin.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.IndexOutOfRangeException">`arrayIndex` is outside the bounds of `array`. -or- `arrayIndex` plus `System.Text.RegularExpressions.GroupCollection.Count` is outside the bounds of `array`.</exception>
  public void CopyTo(Array array, int arrayIndex);

  /// <summary>Copies the elements of the group collection to a `System.Text.RegularExpressions.Group` array, starting at a particular array index.</summary>
  /// <param name="array">The one-dimensional array that is the destination of the elements copied from the group collection. The array must have zero-based indexing.</param>
  /// <param name="arrayIndex">The zero-based index in `array` at which copying begins.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`arrayIndex` is less than zero. -or- `arrayIndex` is greater than the length of `array`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `array` minus `arrayIndex` is less than the group collection count.</exception>
  public void CopyTo(Group[] array, int arrayIndex);

  /// <summary>Provides an enumerator that iterates through the collection.</summary>
  /// <returns>An enumerator that contains all `System.Text.RegularExpressions.Group` objects in the `System.Text.RegularExpressions.GroupCollection`.</returns>
  public IEnumerator GetEnumerator();

  /// <summary>Attempts to retrieve a group identified by the provided name key, if it exists in the group collection.</summary>
  /// <param name="key">A string with the group name key to look for.</param>
  /// <param name="value">When the method returns, the group whose name is `key`, if it is found; otherwise, `null` if not found.</param>
  /// <returns>`true` if a group identified by the provided name key exists; `false` otherwise.</returns>
  public bool TryGetValue(string key, out Group value);
}
