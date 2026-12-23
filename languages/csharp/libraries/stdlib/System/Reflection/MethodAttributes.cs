using System.Reflection;

/// <summary>Specifies flags for method attributes. These flags are defined in the corhdr.h file.</summary>
public enum MethodAttributes {

  /// <summary>Indicates that the member cannot be referenced.</summary>
  PrivateScope,

  /// <summary>Indicates that the method will reuse an existing slot in the vtable. This is the default behavior.</summary>
  ReuseSlot,

  /// <summary>Indicates that the method is accessible only to the current class.</summary>
  Private,

  /// <summary>Indicates that the method is accessible to members of this type and its derived types that are in this assembly only.</summary>
  FamANDAssem,

  /// <summary>Indicates that the method is accessible to any class of this assembly.</summary>
  Assembly,

  /// <summary>Indicates that the method is accessible only to members of this class and its derived classes.</summary>
  Family,

  /// <summary>Indicates that the method is accessible to derived classes anywhere, as well as to any class in the assembly.</summary>
  FamORAssem,

  /// <summary>Indicates that the method is accessible to any object for which this object is in scope.</summary>
  Public,

  /// <summary>Retrieves accessibility information.</summary>
  MemberAccessMask,

  /// <summary>Indicates that the managed method is exported by thunk to unmanaged code.</summary>
  UnmanagedExport,

  /// <summary>Indicates that the method is defined on the type; otherwise, it is defined per instance.</summary>
  Static,

  /// <summary>Indicates that the method cannot be overridden.</summary>
  Final,

  /// <summary>Indicates that the method is virtual.</summary>
  Virtual,

  /// <summary>Indicates that the method hides by name and signature; otherwise, by name only.</summary>
  HideBySig,

  /// <summary>Indicates that the method always gets a new slot in the vtable.</summary>
  NewSlot,

  /// <summary>Retrieves vtable attributes.</summary>
  VtableLayoutMask,

  /// <summary>Indicates that the method can only be overridden when it is also accessible.</summary>
  CheckAccessOnOverride,

  /// <summary>Indicates that the class does not provide an implementation of this method.</summary>
  Abstract,

  /// <summary>Indicates that the method is special. The name describes how this method is special.</summary>
  SpecialName,

  /// <summary>Indicates that the common language runtime checks the name encoding.</summary>
  RTSpecialName,

  /// <summary>Indicates that the method implementation is forwarded through PInvoke (Platform Invocation Services).</summary>
  PinvokeImpl,

  /// <summary>Indicates that the method has security associated with it. Reserved flag for runtime use only.</summary>
  HasSecurity,

  /// <summary>Indicates that the method calls another method containing security code. Reserved flag for runtime use only.</summary>
  RequireSecObject,

  /// <summary>Indicates a reserved flag for runtime use only.</summary>
  ReservedMask,
}
