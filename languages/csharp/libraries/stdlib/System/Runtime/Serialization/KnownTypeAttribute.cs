using System.Runtime.Serialization;

/// <summary>Specifies types that should be recognized by the `System.Runtime.Serialization.DataContractSerializer` when serializing or deserializing a given type.</summary>
public class KnownTypeAttribute : Attribute {

  /// <summary>Gets the name of a method that will return a list of types that should be recognized during serialization or deserialization.</summary>
  /// <returns>A `System.String` that contains the name of the method on the type defined by the `System.Runtime.Serialization.KnownTypeAttribute` class.</returns>
  public string MethodName { get; }

  /// <summary>Gets the type that should be recognized during serialization or deserialization by the `System.Runtime.Serialization.DataContractSerializer`.</summary>
  /// <returns>The `System.Type` that is used during serialization or deserialization.</returns>
  public Type Type { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.KnownTypeAttribute` class with the name of a method that returns an `System.Collections.IEnumerable` of known types.</summary>
  /// <param name="methodName">The name of the method that returns an `System.Collections.IEnumerable` of types used when serializing or deserializing data.</param>
  public KnownTypeAttribute(string methodName);

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.KnownTypeAttribute` class with the specified type.</summary>
  /// <param name="type">The `System.Type` that is included as a known type when serializing or deserializing data.</param>
  public KnownTypeAttribute(Type type);
}
