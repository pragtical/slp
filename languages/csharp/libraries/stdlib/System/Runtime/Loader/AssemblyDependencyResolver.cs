using System.Runtime.Loader;

/// <summary>Allows a program to resolve assemblies and native libraries to paths based on the dependencies of a given assembly.</summary>
public class AssemblyDependencyResolver {

  /// <summary>Initializes a new instance of the `System.Runtime.Loader.AssemblyDependencyResolver` class with a path to a component's assembly.</summary>
  /// <param name="componentAssemblyPath">The path to the component or plugin's managed entry point.</param>
  public AssemblyDependencyResolver(string componentAssemblyPath);

  /// <summary>Resolves a path to an assembly with the given assembly name based on the component's dependencies.</summary>
  /// <param name="assemblyName">The assembly name to resolve.</param>
  /// <returns>The path to an assembly with the given name from the component's deps.json file, or `null` if the assembly does not exist in the deps.json file or is not on disk in the location specified by the deps.json file.</returns>
  public string ResolveAssemblyToPath(AssemblyName assemblyName);

  /// <summary>Resolves a path to a native library with the given name based on the component's dependencies.</summary>
  /// <param name="unmanagedDllName">The name of the native library to resolve.</param>
  /// <returns>The path to a native library with the given name from the component's deps.json file and the current runtime identifier, or `null` if the assembly does not exist in the deps.json file or is not on disk in the location specified by the deps.json file.</returns>
  public string ResolveUnmanagedDllToPath(string unmanagedDllName);
}
