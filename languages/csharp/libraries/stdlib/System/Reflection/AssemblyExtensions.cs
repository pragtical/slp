using System.Reflection;

/// <summary>Use `AssemblyExtensions` from `System.Reflection.AssemblyExtensions`.</summary>
public class AssemblyExtensions {

  /// <summary>Call `AssemblyExtensions.GetExportedTypes(assembly)` to obtain a `Type[]` value.</summary>
  public static Type[] GetExportedTypes(Assembly assembly);

  /// <summary>Call `AssemblyExtensions.GetModules(assembly)` to obtain a `Module[]` value.</summary>
  public static Module[] GetModules(Assembly assembly);

  /// <summary>Call `AssemblyExtensions.GetTypes(assembly)` to obtain a `Type[]` value.</summary>
  public static Type[] GetTypes(Assembly assembly);
}
