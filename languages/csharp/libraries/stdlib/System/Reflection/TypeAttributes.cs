using System.Reflection;

/// <summary>Specifies type attributes.</summary>
public enum TypeAttributes {

  /// <summary>LPTSTR is interpreted as ANSI.</summary>
  AnsiClass,

  /// <summary>Specifies that class fields are automatically laid out by the common language runtime.</summary>
  AutoLayout,

  /// <summary>Specifies that the type is a class.</summary>
  Class,

  /// <summary>Specifies that the class is not public.</summary>
  NotPublic,

  /// <summary>Specifies that the class is public.</summary>
  Public,

  /// <summary>Specifies that the class is nested with public visibility.</summary>
  NestedPublic,

  /// <summary>Specifies that the class is nested with private visibility.</summary>
  NestedPrivate,

  /// <summary>Specifies that the class is nested with family visibility, and is thus accessible only by methods within its own type and any derived types.</summary>
  NestedFamily,

  /// <summary>Specifies that the class is nested with assembly visibility, and is thus accessible only by methods within its assembly.</summary>
  NestedAssembly,

  /// <summary>Specifies that the class is nested with assembly and family visibility, and is thus accessible only by methods lying in the intersection of its family and assembly.</summary>
  NestedFamANDAssem,

  /// <summary>Specifies that the class is nested with family or assembly visibility, and is thus accessible only by methods lying in the union of its family and assembly.</summary>
  NestedFamORAssem,

  /// <summary>Specifies type visibility information.</summary>
  VisibilityMask,

  /// <summary>Specifies that class fields are laid out sequentially, in the order that the fields were emitted to the metadata.</summary>
  SequentialLayout,

  /// <summary>Specifies that class fields are laid out at the specified offsets.</summary>
  ExplicitLayout,

  /// <summary>Read `TypeAttributes.ExtendedLayout` as a `TypeAttributes` value.</summary>
  ExtendedLayout,

  /// <summary>Specifies class layout information.</summary>
  LayoutMask,

  /// <summary>Specifies class semantics information; the current class is contextful (else agile).</summary>
  ClassSemanticsMask,

  /// <summary>Specifies that the type is an interface.</summary>
  Interface,

  /// <summary>Specifies that the type is abstract.</summary>
  Abstract,

  /// <summary>Specifies that the class is concrete and cannot be extended.</summary>
  Sealed,

  /// <summary>Specifies that the class is special in a way denoted by the name.</summary>
  SpecialName,

  /// <summary>Runtime should check name encoding.</summary>
  RTSpecialName,

  /// <summary>Specifies that the class or interface is imported from another module.</summary>
  Import,

  /// <summary>Specifies that the class can be serialized.</summary>
  Serializable,

  /// <summary>Specifies a Windows Runtime type.</summary>
  WindowsRuntime,

  /// <summary>LPTSTR is interpreted as UNICODE.</summary>
  UnicodeClass,

  /// <summary>LPTSTR is interpreted automatically.</summary>
  AutoClass,

  /// <summary>LPSTR is interpreted by some implementation-specific means, which includes the possibility of throwing a `System.NotSupportedException`. Not used in the Microsoft implementation of the .NET Framework.</summary>
  CustomFormatClass,

  /// <summary>Used to retrieve string information for native interoperability.</summary>
  StringFormatMask,

  /// <summary>Type has security associate with it.</summary>
  HasSecurity,

  /// <summary>Attributes reserved for runtime use.</summary>
  ReservedMask,

  /// <summary>Specifies that calling static methods of the type does not force the system to initialize the type.</summary>
  BeforeFieldInit,

  /// <summary>Used to retrieve non-standard encoding information for native interop. The meaning of the values of these 2 bits is unspecified. Not used in the Microsoft implementation of the .NET Framework.</summary>
  CustomFormatMask,
}
