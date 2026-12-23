using System.Runtime.InteropServices;

/// <summary>Describes the original settings of the `System.Runtime.InteropServices.TYPEFLAGS` in the COM type library from which the type was imported.</summary>
public enum TypeLibTypeFlags {

  /// <summary>A type description that describes an `Application` object.</summary>
  FAppObject,

  /// <summary>Instances of the type can be created by `ITypeInfo::CreateInstance`.</summary>
  FCanCreate,

  /// <summary>The type is licensed.</summary>
  FLicensed,

  /// <summary>The type is predefined. The client application should automatically create a single instance of the object that has this attribute. The name of the variable that points to the object is the same as the class name of the object.</summary>
  FPreDeclId,

  /// <summary>The type should not be displayed to browsers.</summary>
  FHidden,

  /// <summary>The type is a control from which other types will be derived, and should not be displayed to users.</summary>
  FControl,

  /// <summary>The interface supplies both `IDispatch` and V-table binding.</summary>
  FDual,

  /// <summary>The interface cannot add members at run time.</summary>
  FNonExtensible,

  /// <summary>The types used in the interface are fully compatible with Automation, including vtable binding support.</summary>
  FOleAutomation,

  /// <summary>This flag is intended for system-level types or types that type browsers should not display.</summary>
  FRestricted,

  /// <summary>The class supports aggregation.</summary>
  FAggregatable,

  /// <summary>The object supports `IConnectionPointWithDefault`, and has default behaviors.</summary>
  FReplaceable,

  /// <summary>Indicates that the interface derives from `IDispatch`, either directly or indirectly.</summary>
  FDispatchable,

  /// <summary>Indicates base interfaces should be checked for name resolution before checking child interfaces. This is the reverse of the default behavior.</summary>
  FReverseBind,
}
