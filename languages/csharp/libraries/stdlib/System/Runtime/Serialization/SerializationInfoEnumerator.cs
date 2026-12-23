using System.Runtime.Serialization;

/// <summary>Provides a formatter-friendly mechanism for parsing the data in `System.Runtime.Serialization.SerializationInfo`. This class cannot be inherited.</summary>
public class SerializationInfoEnumerator {

  /// <summary>Gets the item currently being examined.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator has not started enumerating items or has reached the end of the enumeration.</exception>
  /// <returns>The item currently being examined.</returns>
  public SerializationEntry Current { get; }

  /// <summary>Gets the name for the item currently being examined.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator has not started enumerating items or has reached the end of the enumeration.</exception>
  /// <returns>The item name.</returns>
  public string Name { get; }

  /// <summary>Gets the type of the item currently being examined.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator has not started enumerating items or has reached the end of the enumeration.</exception>
  /// <returns>The type of the item currently being examined.</returns>
  public Type ObjectType { get; }

  /// <summary>Gets the value of the item currently being examined.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enumerator has not started enumerating items or has reached the end of the enumeration.</exception>
  /// <returns>The value of the item currently being examined.</returns>
  public object Value { get; }

  /// <summary>Updates the enumerator to the next item.</summary>
  /// <returns>`true` if a new element is found; otherwise, `false`.</returns>
  public bool MoveNext();

  /// <summary>Resets the enumerator to the first item.</summary>
  public void Reset();
}
