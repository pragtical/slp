using System.Reflection;

/// <summary>Specifies flags for the attributes of a method implementation.</summary>
public enum MethodImplAttributes {

  /// <summary>Specifies that the method implementation is in Microsoft intermediate language (MSIL).</summary>
  IL,

  /// <summary>Specifies that the method is implemented in managed code.</summary>
  Managed,

  /// <summary>Specifies that the method implementation is native.</summary>
  Native,

  /// <summary>Specifies that the method implementation is in Optimized Intermediate Language (OPTIL).</summary>
  OPTIL,

  /// <summary>Specifies flags about code type.</summary>
  CodeTypeMask,

  /// <summary>Specifies that the method implementation is provided by the runtime.</summary>
  Runtime,

  /// <summary>Specifies whether the method is implemented in managed or unmanaged code.</summary>
  ManagedMask,

  /// <summary>Specifies that the method is implemented in unmanaged code.</summary>
  Unmanaged,

  /// <summary>Specifies that the method cannot be inlined.</summary>
  NoInlining,

  /// <summary>Specifies that the method is not defined.</summary>
  ForwardRef,

  /// <summary>Specifies that the method is single-threaded through the body. Static methods (`Shared` in Visual Basic) lock on the type, whereas instance methods lock on the instance. You can also use the C# lock statement or the Visual Basic SyncLock statement for this purpose.</summary>
  Synchronized,

  /// <summary>Specifies that the method is not optimized by the just-in-time (JIT) compiler or by native code generation (see Ngen.exe) when debugging possible code generation problems.</summary>
  NoOptimization,

  /// <summary>Specifies that the method signature is exported exactly as declared.</summary>
  PreserveSig,

  /// <summary>Specifies that the method should be inlined wherever possible.</summary>
  AggressiveInlining,

  /// <summary>Specifies that the method should be optimized whenever possible.</summary>
  AggressiveOptimization,

  /// <summary>Specifies an internal call.</summary>
  InternalCall,

  /// <summary>Read `MethodImplAttributes.Async` as a `MethodImplAttributes` value.</summary>
  Async,

  /// <summary>Specifies a range check value.</summary>
  MaxMethodImplVal,
}
