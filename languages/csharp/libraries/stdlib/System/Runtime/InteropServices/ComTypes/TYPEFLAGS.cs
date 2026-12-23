using System.Runtime.InteropServices.ComTypes;

/// <summary>Defines the properties and attributes of a type description.</summary>
public enum TYPEFLAGS {

  /// <summary>A type description that describes an `Application` object.</summary>
  TYPEFLAG_FAPPOBJECT,

  /// <summary>Instances of the type can be created by `ITypeInfo::CreateInstance`.</summary>
  TYPEFLAG_FCANCREATE,

  /// <summary>The type is licensed.</summary>
  TYPEFLAG_FLICENSED,

  /// <summary>The type is predefined. The client application should automatically create a single instance of the object that has this attribute. The name of the variable that points to the object is the same as the class name of the object.</summary>
  TYPEFLAG_FPREDECLID,

  /// <summary>The type should not be displayed to browsers.</summary>
  TYPEFLAG_FHIDDEN,

  /// <summary>The type is a control from which other types will be derived and should not be displayed to users.</summary>
  TYPEFLAG_FCONTROL,

  /// <summary>The interface supplies both `IDispatch` and VTBL binding.</summary>
  TYPEFLAG_FDUAL,

  /// <summary>The interface cannot add members at run time.</summary>
  TYPEFLAG_FNONEXTENSIBLE,

  /// <summary>The types used in the interface are fully compatible with Automation, including VTBL binding support. Setting dual on an interface sets both this flag and the `System.Runtime.InteropServices.TYPEFLAGS.TYPEFLAG_FDUAL`. This flag is not allowed on dispinterfaces.</summary>
  TYPEFLAG_FOLEAUTOMATION,

  /// <summary>Should not be accessible from macro languages. This flag is intended for system-level types or types that type browsers should not display.</summary>
  TYPEFLAG_FRESTRICTED,

  /// <summary>The class supports aggregation.</summary>
  TYPEFLAG_FAGGREGATABLE,

  /// <summary>The object supports `IConnectionPointWithDefault`, and has default behaviors.</summary>
  TYPEFLAG_FREPLACEABLE,

  /// <summary>Indicates that the interface derives from `IDispatch`, either directly or indirectly. This flag is computed; there is no Object Description Language for the flag.</summary>
  TYPEFLAG_FDISPATCHABLE,

  /// <summary>Indicates base interfaces should be checked for name resolution before checking children, which is the reverse of the default behavior.</summary>
  TYPEFLAG_FREVERSEBIND,

  /// <summary>Indicates that the interface will be using a proxy/stub dynamic link library. This flag specifies that the type library proxy should not be unregistered when the type library is unregistered.</summary>
  TYPEFLAG_FPROXY,
}
