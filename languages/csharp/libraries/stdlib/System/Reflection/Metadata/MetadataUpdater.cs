using System.Reflection.Metadata;

/// <summary>Use `MetadataUpdater` from `System.Reflection.Metadata.MetadataUpdater`.</summary>
public class MetadataUpdater {

  /// <summary>Gets a value that indicates whether the assembly update is enabled and available.</summary>
  /// <returns>`true` if the assembly update is enabled and available; otherwise, `false`.</returns>
  public static bool IsSupported { get; }

  /// <summary>Updates the specified assembly using the provided metadata, IL, and PDB deltas.</summary>
  /// <param name="assembly">The assembly to update.</param>
  /// <param name="metadataDelta">The metadata changes to be applied.</param>
  /// <param name="ilDelta">The IL changes to be applied.</param>
  /// <param name="pdbDelta">The PDB changes to be applied.</param>
  /// <exception cref="T:System.ArgumentException">The assembly argument is not a runtime assembly.</exception>
  /// <exception cref="T:System.ArgumentNullException">The assembly argument is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The assembly is not editable.</exception>
  /// <exception cref="T:System.NotSupportedException">The update could not be applied.</exception>
  public static void ApplyUpdate(Assembly assembly, ReadOnlySpan<byte> metadataDelta, ReadOnlySpan<byte> ilDelta, ReadOnlySpan<byte> pdbDelta);
}
