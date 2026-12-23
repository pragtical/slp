using System.Reflection;

/// <summary>Use `ModuleExtensions` from `System.Reflection.ModuleExtensions`.</summary>
public class ModuleExtensions {

  /// <summary>Call `ModuleExtensions.GetModuleVersionId(module)` to obtain a `Guid` value.</summary>
  public static Guid GetModuleVersionId(Module module);

  /// <summary>Call `ModuleExtensions.HasModuleVersionId(module)` to obtain a `bool` value.</summary>
  public static bool HasModuleVersionId(Module module);
}
