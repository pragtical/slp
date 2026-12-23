using System.Runtime.CompilerServices;

/// <summary>Defines APIs to determine whether specific features are supported by the common language runtime.</summary>
public class RuntimeFeature {

  /// <summary>Represents a runtime feature where types can define ref fields.</summary>
  public const string ByRefFields;

  /// <summary>Represents a runtime feature where byref-like types can be used in generic parameters.</summary>
  public const string ByRefLikeGenerics;

  /// <summary>Represents a runtime feature where overriding methods can return more derived types than the method they override.</summary>
  public const string CovariantReturnsOfClasses;

  /// <summary>Represents a runtime feature where interfaces can define default method implementations.</summary>
  public const string DefaultImplementationsOfInterfaces;

  /// <summary>Indicates that this version of the runtime supports `System.IntPtr` and `System.UIntPtr` as numeric types.</summary>
  public const string NumericIntPtr;

  /// <summary>Represents the portable PDB runtime feature.</summary>
  public const string PortablePdb;

  /// <summary>Represents a runtime feature where C# function pointers can be declared with an unmanaged calling convention.</summary>
  public const string UnmanagedSignatureCallingConvention;

  /// <summary>Indicates that this version of runtime supports virtual static members of interfaces.</summary>
  public const string VirtualStaticsInInterfaces;

  /// <summary>Gets a value that indicates whether the runtime compiles dynamic code.</summary>
  /// <returns>`true` if the runtime compiles dynamic code; `false` if it doesn't compile dynamic code or doesn't know about this property.</returns>
  public static bool IsDynamicCodeCompiled { get; }

  /// <summary>Gets a value that indicates whether the runtime supports dynamic code.</summary>
  /// <returns>`true` if the runtime supports dynamic code; `false` if it doesn't support dynamic code or doesn't know about this property.</returns>
  public static bool IsDynamicCodeSupported { get; }

  /// <summary>Access the `bool` property `RuntimeFeature.IsMultithreadingSupported`.</summary>
  public static bool IsMultithreadingSupported { get; }

  /// <summary>Determines whether a specified feature is supported by the common language runtime.</summary>
  /// <param name="feature">The name of the feature.</param>
  /// <returns>`true` if `feature` is supported; otherwise, `false`.</returns>
  public static bool IsSupported(string feature);
}
