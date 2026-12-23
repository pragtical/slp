using System.Runtime;

/// <summary>Specifies patch band information for targeted patching of .NET.</summary>
public class AssemblyTargetedPatchBandAttribute : Attribute {

  /// <summary>Gets the patch band.</summary>
  /// <returns>The patch band information.</returns>
  public string TargetedPatchBand { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.AssemblyTargetedPatchBandAttribute` class.</summary>
  /// <param name="targetedPatchBand">The patch band.</param>
  public AssemblyTargetedPatchBandAttribute(string targetedPatchBand);
}
