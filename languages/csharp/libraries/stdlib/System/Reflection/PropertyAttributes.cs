using System.Reflection;

/// <summary>Defines the attributes that can be associated with a property. These attribute values are defined in corhdr.h.</summary>
public enum PropertyAttributes {

  /// <summary>Specifies that no attributes are associated with a property.</summary>
  None,

  /// <summary>Specifies that the property is special, with the name describing how the property is special.</summary>
  SpecialName,

  /// <summary>Specifies that the metadata internal APIs check the name encoding.</summary>
  RTSpecialName,

  /// <summary>Specifies that the property has a default value.</summary>
  HasDefault,

  /// <summary>Reserved.</summary>
  Reserved2,

  /// <summary>Reserved.</summary>
  Reserved3,

  /// <summary>Reserved.</summary>
  Reserved4,

  /// <summary>Specifies a flag reserved for runtime use only.</summary>
  ReservedMask,
}
