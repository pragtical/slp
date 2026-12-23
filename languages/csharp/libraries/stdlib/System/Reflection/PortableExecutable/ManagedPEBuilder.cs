using System.Reflection.PortableExecutable;

/// <summary>Use `ManagedPEBuilder` from `System.Reflection.PortableExecutable.ManagedPEBuilder`.</summary>
public class ManagedPEBuilder : PEBuilder {

  /// <summary>Read `ManagedPEBuilder.ManagedResourcesDataAlignment` as a `int` value.</summary>
  public const int ManagedResourcesDataAlignment;

  /// <summary>Read `ManagedPEBuilder.MappedFieldDataAlignment` as a `int` value.</summary>
  public const int MappedFieldDataAlignment;

  /// <summary>Call `new ManagedPEBuilder(header, metadataRootBuilder, ilStream, mappedFieldData, managedResources, nativeResources, debugDirectoryBuilder, strongNameSignatureSize, entryPoint, flags, deterministicIdProvider)`.</summary>
  public ManagedPEBuilder(PEHeaderBuilder header, MetadataRootBuilder metadataRootBuilder, BlobBuilder ilStream, BlobBuilder mappedFieldData = default, BlobBuilder managedResources = default, ResourceSectionBuilder nativeResources = default, DebugDirectoryBuilder debugDirectoryBuilder = default, int strongNameSignatureSize = 128, MethodDefinitionHandle entryPoint = default, CorFlags flags = 1, Func<IEnumerable<Blob>,BlobContentId> deterministicIdProvider = default);

  /// <summary>Call `Sign(peImage, signatureProvider)`.</summary>
  public void Sign(BlobBuilder peImage, Func<IEnumerable<Blob>,byte[]> signatureProvider);
}
