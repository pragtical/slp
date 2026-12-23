using System.Reflection;

/// <summary>Provides information about an `System.Reflection.Assembly` reference.</summary>
public enum AssemblyNameFlags {

  /// <summary>Specifies that no flags are in effect.</summary>
  None,

  /// <summary>Specifies that a public key is formed from the full public key rather than the public key token.</summary>
  PublicKey,

  /// <summary>Specifies that the assembly can be retargeted at runtime to an assembly from a different publisher. This value supports the .NET Framework infrastructure and is not intended to be used directly from your code.</summary>
  Retargetable,

  /// <summary>Specifies that just-in-time (JIT) compiler optimization is disabled for the assembly. This is the exact opposite of the meaning that is suggested by the member name.</summary>
  EnableJITcompileOptimizer,

  /// <summary>Specifies that just-in-time (JIT) compiler tracking is enabled for the assembly.</summary>
  EnableJITcompileTracking,
}
