using System.Reflection.Metadata;

/// <summary>Specifies how arguments in a given signature are passed from the caller to the callee. The underlying values of the fields in this type correspond to the representation in the leading signature byte represented by a `System.Reflection.Metadata.SignatureHeader` structure.</summary>
public enum SignatureCallingConvention {

  /// <summary>A managed calling convention with a fixed-length argument list.</summary>
  Default,

  /// <summary>An unmanaged C/C++ style calling convention where the call stack is cleaned by the caller.</summary>
  CDecl,

  /// <summary>An unmanaged calling convention where the call stack is cleaned up by the callee.</summary>
  StdCall,

  /// <summary>An unmanaged C++ style calling convention for calling instance member functions with a fixed argument list.</summary>
  ThisCall,

  /// <summary>An unmanaged calling convention where arguments are passed in registers when possible.</summary>
  FastCall,

  /// <summary>A managed calling convention for passing extra arguments.</summary>
  VarArgs,

  /// <summary>Indicates that the specifics of the unmanaged calling convention are encoded as modopts.</summary>
  Unmanaged,
}
