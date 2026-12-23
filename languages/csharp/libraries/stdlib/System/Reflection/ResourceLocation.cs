using System.Reflection;

/// <summary>Specifies the resource location.</summary>
public enum ResourceLocation {

  /// <summary>Specifies an embedded (that is, non-linked) resource.</summary>
  Embedded,

  /// <summary>Specifies that the resource is contained in another assembly.</summary>
  ContainedInAnotherAssembly,

  /// <summary>Specifies that the resource is contained in the manifest file.</summary>
  ContainedInManifestFile,
}
