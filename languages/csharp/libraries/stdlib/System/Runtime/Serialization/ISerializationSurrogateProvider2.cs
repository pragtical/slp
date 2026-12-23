using System.Runtime.Serialization;

/// <summary>Provides the methods needed to substitute one type for another by DataContractSerializer during export and import of XML schema documents (XSD). This interface builds upon `System.Runtime.Serialization.ISerializationSurrogateProvider`.</summary>
public interface ISerializationSurrogateProvider2 {

  /// <summary>During schema export operations, inserts annotations into the schema for non-`null` return values.</summary>
  /// <param name="memberInfo">A `System.Reflection.MemberInfo` that describes the member.</param>
  /// <param name="dataContractType">The data contract type to be annotated.</param>
  /// <returns>An object that represents the annotation to be inserted into the XML schema definition.</returns>
  public object GetCustomDataToExport(MemberInfo memberInfo, Type dataContractType);

  /// <summary>During schema export operations, inserts annotations into the schema for non-`null` return values.</summary>
  /// <param name="runtimeType">The runtime type to be replaced.</param>
  /// <param name="dataContractType">The data contract type to be annotated.</param>
  /// <returns>An object that represents the annotation to be inserted into the XML schema definition.</returns>
  public object GetCustomDataToExport(Type runtimeType, Type dataContractType);

  /// <summary>Sets the collection of known types to use for serialization and deserialization of the custom data objects.</summary>
  /// <param name="customDataTypes">A collection of `System.Type` instances to add known types to.</param>
  public void GetKnownCustomDataTypes(Collection<Type> customDataTypes);

  /// <summary>During schema import, returns the type referenced by the schema.</summary>
  /// <param name="typeName">The name of the type in the schema.</param>
  /// <param name="typeNamespace">The namespace of the type in the schema.</param>
  /// <param name="customData">The object that represents the annotation inserted into the XML schema definition, which is data that can be used for finding the referenced type.</param>
  /// <returns>The `System.Type` to use for the referenced type.</returns>
  public Type GetReferencedTypeOnImport(string typeName, string typeNamespace, object customData);
}
