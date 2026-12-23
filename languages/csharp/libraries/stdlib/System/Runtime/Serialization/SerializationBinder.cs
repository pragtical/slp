using System.Runtime.Serialization;

/// <summary>Allows users to control class loading and mandate what class to load.</summary>
public class SerializationBinder {

  /// <summary>When overridden in a derived class, controls the binding of a serialized object to a type.</summary>
  /// <param name="serializedType">The type of the object the formatter creates a new instance of.</param>
  /// <param name="assemblyName">Specifies the `System.Reflection.Assembly` name of the serialized object.</param>
  /// <param name="typeName">Specifies the `System.Type` name of the serialized object.</param>
  public void BindToName(Type serializedType, out string assemblyName, out string typeName);

  /// <summary>When overridden in a derived class, controls the binding of a serialized object to a type.</summary>
  /// <param name="assemblyName">Specifies the `System.Reflection.Assembly` name of the serialized object.</param>
  /// <param name="typeName">Specifies the `System.Type` name of the serialized object.</param>
  /// <returns>The type of the object the formatter creates a new instance of.</returns>
  public Type BindToType(string assemblyName, string typeName);
}
