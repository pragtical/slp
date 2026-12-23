using System.Reflection;

/// <summary>Use `AssemblyFlags` from `System.Reflection.AssemblyFlags`.</summary>
public enum AssemblyFlags {

  /// <summary>The assembly reference holds the full (unhashed) public key. Not applicable on assembly definition.</summary>
  PublicKey,

  /// <summary>The implementation of the referenced assembly used at runtime is not expected to match the version seen at compile time.</summary>
  Retargetable,

  /// <summary>The assembly contains Windows Runtime code.</summary>
  WindowsRuntime,

  /// <summary>Content type masked bits that correspond to values of `System.Reflection.AssemblyContentType`.</summary>
  ContentTypeMask,

  /// <summary>Just-In-Time (JIT) compiler optimization is disabled for the assembly.</summary>
  DisableJitCompileOptimizer,

  /// <summary>Just-In-Time (JIT) compiler tracking is enabled for the assembly.</summary>
  EnableJitCompileTracking,
}
