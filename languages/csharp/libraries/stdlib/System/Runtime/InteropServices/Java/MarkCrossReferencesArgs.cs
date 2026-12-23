using System.Runtime.InteropServices.Java;

/// <summary>Use `MarkCrossReferencesArgs` from `System.Runtime.InteropServices.Java.MarkCrossReferencesArgs`.</summary>
public struct MarkCrossReferencesArgs {

  /// <summary>Read `MarkCrossReferencesArgs.ComponentCount` as a `UIntPtr` value.</summary>
  public UIntPtr ComponentCount;

  /// <summary>Read `MarkCrossReferencesArgs.Components` as a `StronglyConnectedComponent*` value.</summary>
  public StronglyConnectedComponent* Components;

  /// <summary>Read `MarkCrossReferencesArgs.CrossReferenceCount` as a `UIntPtr` value.</summary>
  public UIntPtr CrossReferenceCount;

  /// <summary>Read `MarkCrossReferencesArgs.CrossReferences` as a `ComponentCrossReference*` value.</summary>
  public ComponentCrossReference* CrossReferences;
}
