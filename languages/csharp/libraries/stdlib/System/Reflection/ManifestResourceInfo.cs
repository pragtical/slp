using System.Reflection;

/// <summary>Provides access to manifest resources, which are XML files that describe application dependencies.</summary>
public class ManifestResourceInfo {

  /// <summary>Gets the name of the file that contains the manifest resource, if it is not the same as the manifest file.</summary>
  /// <returns>The manifest resource's file name.</returns>
  public string FileName { get; }

  /// <summary>Gets the containing assembly for the manifest resource.</summary>
  /// <returns>The manifest resource's containing assembly.</returns>
  public Assembly ReferencedAssembly { get; }

  /// <summary>Gets the manifest resource's location.</summary>
  /// <returns>A bitwise combination of `System.Reflection.ResourceLocation` flags that indicates the location of the manifest resource.</returns>
  public ResourceLocation ResourceLocation { get; }

  /// <summary>Initializes a new instance of the `System.Reflection.ManifestResourceInfo` class for a resource that is contained by the specified assembly and file, and that has the specified location.</summary>
  /// <param name="containingAssembly">The assembly that contains the manifest resource.</param>
  /// <param name="containingFileName">The name of the file that contains the manifest resource, if the file is not the same as the manifest file.</param>
  /// <param name="resourceLocation">A bitwise combination of enumeration values that provides information about the location of the manifest resource.</param>
  public ManifestResourceInfo(Assembly containingAssembly, string containingFileName, ResourceLocation resourceLocation);
}
