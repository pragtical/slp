using System.Reflection;

/// <summary>Use `ManifestResourceAttributes` from `System.Reflection.ManifestResourceAttributes`.</summary>
public enum ManifestResourceAttributes {

  /// <summary>The resource is exported from the assembly.</summary>
  Public,

  /// <summary>The resource is not exported from the assembly.</summary>
  Private,

  /// <summary>Masks just the visibility-related attributes.</summary>
  VisibilityMask,
}
