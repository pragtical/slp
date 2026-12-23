using System.Runtime.Serialization.DataContracts;

/// <summary>Use `DataMember` from `System.Runtime.Serialization.DataContracts.DataMember`.</summary>
public class DataMember {

  /// <summary>Access the `bool` property `DataMember.EmitDefaultValue`.</summary>
  public bool EmitDefaultValue { get; }

  /// <summary>Access the `bool` property `DataMember.IsNullable`.</summary>
  public bool IsNullable { get; }

  /// <summary>Access the `bool` property `DataMember.IsRequired`.</summary>
  public bool IsRequired { get; }

  /// <summary>Access the `DataContract` property `DataMember.MemberTypeContract`.</summary>
  public DataContract MemberTypeContract { get; }

  /// <summary>Access the `string` property `DataMember.Name`.</summary>
  public string Name { get; }

  /// <summary>Access the `long` property `DataMember.Order`.</summary>
  public long Order { get; }
}
