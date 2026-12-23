using System.Runtime.Serialization.DataContracts;

/// <summary>Represents a data contract that defines serialization and deserialization behavior for types.</summary>
public class DataContract {

  /// <summary>Gets the base data contract for this data contract.</summary>
  public DataContract BaseContract { get; }

  /// <summary>Gets the contract type name for this data contract.</summary>
  public string ContractType { get; }

  /// <summary>Access the `ReadOnlyCollection&lt;DataMember&gt;` property `DataContract.DataMembers`.</summary>
  public ReadOnlyCollection<DataMember> DataMembers { get; }

  /// <summary>Access the `bool` property `DataContract.IsBuiltInDataContract`.</summary>
  public bool IsBuiltInDataContract { get; }

  /// <summary>Access the `bool` property `DataContract.IsISerializable`.</summary>
  public bool IsISerializable { get; }

  /// <summary>Gets a value indicating whether the data contract is serialized by reference.</summary>
  public bool IsReference { get; }

  /// <summary>Gets a value indicating whether the data contract represents a value type.</summary>
  public bool IsValueType { get; }

  /// <summary>Access the `Dictionary&lt;XmlQualifiedName,DataContract&gt;` property `DataContract.KnownDataContracts`.</summary>
  public Dictionary<XmlQualifiedName,DataContract> KnownDataContracts { get; }

  /// <summary>Access the `Type` property `DataContract.OriginalUnderlyingType`.</summary>
  public Type OriginalUnderlyingType { get; }

  /// <summary>Access the `XmlDictionaryString` property `DataContract.TopLevelElementName`.</summary>
  public XmlDictionaryString TopLevelElementName { get; }

  /// <summary>Access the `XmlDictionaryString` property `DataContract.TopLevelElementNamespace`.</summary>
  public XmlDictionaryString TopLevelElementNamespace { get; }

  /// <summary>Access the `Type` property `DataContract.UnderlyingType`.</summary>
  public Type UnderlyingType { get; }

  /// <summary>Gets the XML qualified name for the data contract.</summary>
  public XmlQualifiedName XmlName { get; }

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `GetArrayTypeName(isNullable)` to obtain a `XmlQualifiedName` value.</summary>
  public XmlQualifiedName GetArrayTypeName(bool isNullable);

  /// <summary>Call `DataContract.GetBuiltInDataContract(name, ns)` to obtain a `DataContract` value.</summary>
  public static DataContract GetBuiltInDataContract(string name, string ns);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `DataContract.GetXmlName(type)` to obtain a `XmlQualifiedName` value.</summary>
  public static XmlQualifiedName GetXmlName(Type type);

  /// <summary>Call `IsDictionaryLike(keyName, valueName, itemName)` to obtain a `bool` value.</summary>
  public bool IsDictionaryLike(out string keyName, out string valueName, out string itemName);
}
