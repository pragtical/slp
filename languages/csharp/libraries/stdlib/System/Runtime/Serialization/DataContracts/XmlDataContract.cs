using System.Runtime.Serialization.DataContracts;

/// <summary>Use `XmlDataContract` from `System.Runtime.Serialization.DataContracts.XmlDataContract`.</summary>
public class XmlDataContract : DataContract {

  /// <summary>Access the `string` property `XmlDataContract.ContractType`.</summary>
  public string ContractType { get; }

  /// <summary>Access the `bool` property `XmlDataContract.HasRoot`.</summary>
  public bool HasRoot { get; }

  /// <summary>Access the `bool` property `XmlDataContract.IsAnonymous`.</summary>
  public bool IsAnonymous { get; }

  /// <summary>Access the `bool` property `XmlDataContract.IsBuiltInDataContract`.</summary>
  public bool IsBuiltInDataContract { get; }

  /// <summary>Access the `bool` property `XmlDataContract.IsTopLevelElementNullable`.</summary>
  public bool IsTopLevelElementNullable { get; }

  /// <summary>Access the `bool` property `XmlDataContract.IsTypeDefinedOnImport`.</summary>
  public bool IsTypeDefinedOnImport { get; set; }

  /// <summary>Access the `bool` property `XmlDataContract.IsValueType`.</summary>
  public bool IsValueType { get; set; }

  /// <summary>Access the `Dictionary&lt;XmlQualifiedName,DataContract&gt;` property `XmlDataContract.KnownDataContracts`.</summary>
  public Dictionary<XmlQualifiedName,DataContract> KnownDataContracts { get; }

  /// <summary>Access the `XmlDictionaryString` property `XmlDataContract.TopLevelElementName`.</summary>
  public XmlDictionaryString TopLevelElementName { get; }

  /// <summary>Access the `XmlDictionaryString` property `XmlDataContract.TopLevelElementNamespace`.</summary>
  public XmlDictionaryString TopLevelElementNamespace { get; }

  /// <summary>Access the `XmlSchemaType` property `XmlDataContract.XsdType`.</summary>
  public XmlSchemaType XsdType { get; }
}
