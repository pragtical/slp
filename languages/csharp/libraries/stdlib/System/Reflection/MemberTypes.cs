using System.Reflection;

/// <summary>Marks each type of member that is defined as a derived class of `System.Reflection.MemberInfo`.</summary>
public enum MemberTypes {

  /// <summary>Specifies that the member is a constructor.</summary>
  Constructor,

  /// <summary>Specifies that the member is an event.</summary>
  Event,

  /// <summary>Specifies that the member is a field.</summary>
  Field,

  /// <summary>Specifies that the member is a method.</summary>
  Method,

  /// <summary>Specifies that the member is a property.</summary>
  Property,

  /// <summary>Specifies that the member is a type.</summary>
  TypeInfo,

  /// <summary>Specifies that the member is a custom member type.</summary>
  Custom,

  /// <summary>Specifies that the member is a nested type.</summary>
  NestedType,

  /// <summary>Specifies all member types.</summary>
  All,
}
