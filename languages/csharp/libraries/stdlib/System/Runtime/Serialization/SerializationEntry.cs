using System.Runtime.Serialization;

/// <summary>Holds the value, `System.Type`, and name of a serialized object.</summary>
public struct SerializationEntry {

  /// <summary>Gets the name of the object.</summary>
  /// <returns>The name of the object.</returns>
  public string Name { get; }

  /// <summary>Gets the `System.Type` of the object.</summary>
  /// <returns>The `System.Type` of the object.</returns>
  public Type ObjectType { get; }

  /// <summary>Gets the value contained in the object.</summary>
  /// <returns>The value contained in the object.</returns>
  public object Value { get; }
}
