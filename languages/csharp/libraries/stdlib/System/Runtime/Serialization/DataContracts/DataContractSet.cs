using System.Runtime.Serialization.DataContracts;

/// <summary>Use `DataContractSet` from `System.Runtime.Serialization.DataContracts.DataContractSet`.</summary>
public class DataContractSet {

  /// <summary>Access the `Dictionary&lt;XmlQualifiedName,DataContract&gt;` property `DataContractSet.Contracts`.</summary>
  public Dictionary<XmlQualifiedName,DataContract> Contracts { get; }

  /// <summary>Access the `Dictionary&lt;XmlQualifiedName,DataContract&gt;` property `DataContractSet.KnownTypesForObject`.</summary>
  public Dictionary<XmlQualifiedName,DataContract> KnownTypesForObject { get; }

  /// <summary>Access the `Dictionary&lt;DataContract,object&gt;` property `DataContractSet.ProcessedContracts`.</summary>
  public Dictionary<DataContract,object> ProcessedContracts { get; }

  /// <summary>Access the `Hashtable` property `DataContractSet.SurrogateData`.</summary>
  public Hashtable SurrogateData { get; }

  /// <summary>Call `new DataContractSet(dataContractSet)`.</summary>
  public DataContractSet(DataContractSet dataContractSet);

  /// <summary>Call `new DataContractSet(dataContractSurrogate, referencedTypes, referencedCollectionTypes)`.</summary>
  public DataContractSet(ISerializationSurrogateProvider dataContractSurrogate, IEnumerable<Type> referencedTypes, IEnumerable<Type> referencedCollectionTypes);

  /// <summary>Call `GetDataContract(type)` to obtain a `DataContract` value.</summary>
  public DataContract GetDataContract(Type type);

  /// <summary>Call `GetDataContract(key)` to obtain a `DataContract` value.</summary>
  public DataContract GetDataContract(XmlQualifiedName key);

  /// <summary>Call `GetReferencedType(xmlName, dataContract, referencedContract, genericParameters, supportGenericTypes)` to obtain a `Type` value.</summary>
  public Type GetReferencedType(XmlQualifiedName xmlName, DataContract dataContract, out DataContract referencedContract, out object[] genericParameters, Nullable<bool> supportGenericTypes = default);

  /// <summary>Call `ImportSchemaSet(schemaSet, elements, importXmlDataType)` to obtain a `List&lt;XmlQualifiedName&gt;` value.</summary>
  public List<XmlQualifiedName> ImportSchemaSet(XmlSchemaSet schemaSet, IEnumerable<XmlSchemaElement> elements, bool importXmlDataType);

  /// <summary>Call `ImportSchemaSet(schemaSet, typeNames, importXmlDataType)`.</summary>
  public void ImportSchemaSet(XmlSchemaSet schemaSet, IEnumerable<XmlQualifiedName> typeNames, bool importXmlDataType);
}
