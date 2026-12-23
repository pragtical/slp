using System.Reflection;

/// <summary>Specifies flags that describe the attributes of a field.</summary>
public enum FieldAttributes {

  /// <summary>Specifies that the field cannot be referenced.</summary>
  PrivateScope,

  /// <summary>Specifies that the field is accessible only by the parent type.</summary>
  Private,

  /// <summary>Specifies that the field is accessible only by subtypes in this assembly.</summary>
  FamANDAssem,

  /// <summary>Specifies that the field is accessible throughout the assembly.</summary>
  Assembly,

  /// <summary>Specifies that the field is accessible only by type and subtypes.</summary>
  Family,

  /// <summary>Specifies that the field is accessible by subtypes anywhere, as well as throughout this assembly.</summary>
  FamORAssem,

  /// <summary>Specifies that the field is accessible by any member for whom this scope is visible.</summary>
  Public,

  /// <summary>Specifies the access level of a given field.</summary>
  FieldAccessMask,

  /// <summary>Specifies that the field represents the defined type, or else it is per-instance.</summary>
  Static,

  /// <summary>Specifies that the field is initialized only, and can be set only in the body of a constructor.</summary>
  InitOnly,

  /// <summary>Specifies that the field's value is a compile-time (static or early bound) constant. Any attempt to set it throws a `System.FieldAccessException`.</summary>
  Literal,

  /// <summary>Specifies that the field does not have to be serialized when the type is remoted.</summary>
  NotSerialized,

  /// <summary>Specifies that the field has a relative virtual address (RVA). The RVA is the location of the method body in the current image, as an address relative to the start of the image file in which it is located.</summary>
  HasFieldRVA,

  /// <summary>Specifies a special method, with the name describing how the method is special.</summary>
  SpecialName,

  /// <summary>Specifies that the common language runtime (metadata internal APIs) should check the name encoding.</summary>
  RTSpecialName,

  /// <summary>Specifies that the field has marshaling information.</summary>
  HasFieldMarshal,

  /// <summary>Reserved for future use.</summary>
  PinvokeImpl,

  /// <summary>Specifies that the field has a default value.</summary>
  HasDefault,

  /// <summary>Reserved.</summary>
  ReservedMask,
}
