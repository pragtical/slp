using System.Reflection.Metadata;

/// <summary>Use `AssemblyExtensions` from `System.Reflection.Metadata.AssemblyExtensions`.</summary>
public class AssemblyExtensions {

  /// <summary>Retrieves the metadata section of the assembly, for use with `System.Reflection.Metadata.MetadataReader`.</summary>
  /// <param name="assembly">The assembly from which to retrieve the metadata.</param>
  /// <param name="blob">When this method returns, contains the pointer to the metadata section blob.</param>
  /// <param name="length">When this method returns, contains the length of the metadata section blob.</param>
  /// <returns>`true` if the metadata is retrieved successfully; `false` upon failure. The metadata might not be available for some assemblies, such as `System.Reflection.Emit.AssemblyBuilder` and AOT images.</returns>
  public static bool TryGetRawMetadata(Assembly assembly, out byte* blob, out int length);
}
