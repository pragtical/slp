using System.Diagnostics;

/// <summary>Modifies code generation for runtime just-in-time (JIT) debugging. This class cannot be inherited.</summary>
public class DebuggableAttribute : Attribute {

  /// <summary>Gets the debugging modes for the attribute.</summary>
  /// <returns>A bitwise combination of the `System.Diagnostics.DebuggableAttribute.DebuggingModes` values describing the debugging mode for the just-in-time (JIT) compiler. The default is `System.Diagnostics.DebuggableAttribute.DebuggingModes.Default`.</returns>
  public DebuggingModes DebuggingFlags { get; }

  /// <summary>Gets a value that indicates whether the runtime optimizer is disabled.</summary>
  /// <returns>`true` if the runtime optimizer is disabled; otherwise, `false`.</returns>
  public bool IsJITOptimizerDisabled { get; }

  /// <summary>Gets a value that indicates whether the runtime will track information during code generation for the debugger.</summary>
  /// <returns>`true` if the runtime will track information during code generation for the debugger; otherwise, `false`.</returns>
  public bool IsJITTrackingEnabled { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggableAttribute` class, using the specified tracking and optimization options for the just-in-time (JIT) compiler.</summary>
  /// <param name="isJITTrackingEnabled">`true` to enable debugging; otherwise, `false`.</param>
  /// <param name="isJITOptimizerDisabled">`true` to disable the optimizer for execution; otherwise, `false`.</param>
  public DebuggableAttribute(bool isJITTrackingEnabled, bool isJITOptimizerDisabled);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggableAttribute` class, using the specified debugging modes for the just-in-time (JIT) compiler.</summary>
  /// <param name="modes">A bitwise combination of the `System.Diagnostics.DebuggableAttribute.DebuggingModes` values specifying the debugging mode for the JIT compiler.</param>
  public DebuggableAttribute(DebuggingModes modes);

  /// <summary>Specifies the debugging mode for the just-in-time (JIT) compiler.</summary>
  public enum DebuggingModes {

    /// <summary>Starting with the .NET Framework version 2.0, JIT tracking information is always generated, and this flag has the same effect as `System.Diagnostics.DebuggableAttribute.DebuggingModes.Default`, except that it sets the `System.Diagnostics.DebuggableAttribute.IsJITTrackingEnabled` property to `false`. However, because JIT tracking is always enabled, the property value is ignored in version 2.0 or later. Note that, unlike the `System.Diagnostics.DebuggableAttribute.DebuggingModes.DisableOptimizations` flag, the `System.Diagnostics.DebuggableAttribute.DebuggingModes.None` flag cannot be used to disable JIT optimizations.</summary>
    None,

    /// <summary>Instructs the just-in-time (JIT) compiler to use its default behavior, which includes enabling optimizations, disabling Edit and Continue support, and using symbol store sequence points if present. Starting with the .NET Framework version 2.0, JIT tracking information, the Microsoft intermediate language (MSIL) offset to the native-code offset within a method, is always generated.</summary>
    Default,

    /// <summary>Use the implicit MSIL sequence points, not the program database (PDB) sequence points. The symbolic information normally includes at least one Microsoft intermediate language (MSIL) offset for each source line. When the just-in-time (JIT) compiler is about to compile a method, it asks the profiling services for a list of MSIL offsets that should be preserved. These MSIL offsets are called sequence points.</summary>
    IgnoreSymbolStoreSequencePoints,

    /// <summary>Enable edit and continue. Edit and continue enables you to make changes to your source code while your program is in break mode. The ability to edit and continue is compiler dependent.</summary>
    EnableEditAndContinue,

    /// <summary>Disable optimizations performed by the compiler to make your output file smaller, faster, and more efficient. Optimizations result in code rearrangement in the output file, which can make debugging difficult. Typically optimization should be disabled while debugging. In versions 2.0 or later, combine this value with Default (Default | DisableOptimizations) to enable JIT tracking and disable optimizations.</summary>
    DisableOptimizations,
  }
}
