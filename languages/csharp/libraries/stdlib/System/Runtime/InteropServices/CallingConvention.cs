using System.Runtime.InteropServices;

/// <summary>Specifies the calling convention required to call methods implemented in unmanaged code.</summary>
public enum CallingConvention {

  /// <summary>This member is not actually a calling convention, but instead uses the default platform calling convention.</summary>
  Winapi,

  /// <summary>The caller cleans the stack. This enables calling functions with `varargs`, which makes it appropriate to use for methods that accept a variable number of parameters, such as `Printf`.</summary>
  Cdecl,

  /// <summary>The callee cleans the stack.</summary>
  StdCall,

  /// <summary>The first parameter is the `this` pointer and is stored in register ECX. Other parameters are pushed on the stack. This calling convention is used to call methods on classes exported from an unmanaged DLL.</summary>
  ThisCall,

  /// <summary>This calling convention is not supported.</summary>
  FastCall,
}
