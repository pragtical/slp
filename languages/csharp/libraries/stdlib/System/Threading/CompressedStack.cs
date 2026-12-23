using System.Threading;

/// <summary>Provides methods for setting and capturing the compressed stack on the current thread. This class cannot be inherited.</summary>
public class CompressedStack {

  /// <summary>Captures the compressed stack from the current thread.</summary>
  /// <returns>A `System.Threading.CompressedStack` object.</returns>
  public static CompressedStack Capture();

  /// <summary>Creates a copy of the current compressed stack.</summary>
  /// <returns>A `System.Threading.CompressedStack` object representing the current compressed stack.</returns>
  public CompressedStack CreateCopy();

  /// <summary>Gets the compressed stack for the current thread.</summary>
  /// <exception cref="T:System.Security.SecurityException">A caller in the call chain does not have permission to access unmanaged code. -or- The request for `System.Security.Permissions.StrongNameIdentityPermission` failed.</exception>
  /// <returns>A `System.Threading.CompressedStack` for the current thread.</returns>
  public static CompressedStack GetCompressedStack();

  /// <summary>Sets the `System.Runtime.Serialization.SerializationInfo` object with the logical context information needed to recreate an instance of this execution context.</summary>
  /// <param name="info">The `System.Runtime.Serialization.SerializationInfo` object to be populated with serialization information.</param>
  /// <param name="context">The `System.Runtime.Serialization.StreamingContext` structure representing the destination context of the serialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Runs a method in the specified compressed stack on the current thread.</summary>
  /// <param name="compressedStack">The `System.Threading.CompressedStack` to set.</param>
  /// <param name="callback">A `System.Threading.ContextCallback` that represents the method to be run in the specified security context.</param>
  /// <param name="state">The object to be passed to the callback method.</param>
  /// <exception cref="T:System.ArgumentException">`compressedStack` is `null`.</exception>
  public static void Run(CompressedStack compressedStack, ContextCallback callback, object state);
}
