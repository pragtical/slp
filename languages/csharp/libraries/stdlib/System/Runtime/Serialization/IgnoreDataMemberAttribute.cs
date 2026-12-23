using System.Runtime.Serialization;

/// <summary>When applied to the member of a type, specifies that the member is not part of a data contract and is not serialized.</summary>
public class IgnoreDataMemberAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.Serialization.IgnoreDataMemberAttribute` class.</summary>
  public IgnoreDataMemberAttribute();
}
