using System.Runtime.Serialization;

/// <summary>Provides the methods needed to construct a serialization surrogate that extends the `System.Runtime.Serialization.DataContractSerializer`. A serialization surrogate is used during serialization and deserialization to substitute one type for another.</summary>
public interface ISerializationSurrogateProvider {

  /// <summary>During deserialization, returns an object that is a substitute for the specified object.</summary>
  /// <param name="obj">The deserialized object to be substituted.</param>
  /// <param name="targetType">The `System.Type` that the substituted object should be assigned to.</param>
  /// <returns>The substituted deserialized object.</returns>
  public object GetDeserializedObject(object obj, Type targetType);

  /// <summary>During serialization, returns an object that substitutes the specified object.</summary>
  /// <param name="obj">The object to substitute.</param>
  /// <param name="targetType">The `System.Type` that the substituted object should be assigned to.</param>
  /// <returns>The substituted object that will be serialized.</returns>
  public object GetObjectToSerialize(object obj, Type targetType);

  /// <summary>During serialization, deserialization, and schema import and export, returns a data contract type that substitutes the specified type.</summary>
  /// <param name="type">The type to substitute.</param>
  /// <returns>The `System.Type` to substitute for the `type` value.</returns>
  public Type GetSurrogateType(Type type);
}
