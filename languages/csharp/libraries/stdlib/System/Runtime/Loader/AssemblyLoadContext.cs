using System.Runtime.Loader;

/// <summary>Represents the runtime's concept of a scope for assembly loading.</summary>
public class AssemblyLoadContext {

  /// <summary>Returns a collection of all `System.Runtime.Loader.AssemblyLoadContext` instances.</summary>
  /// <returns>A collection of all `System.Runtime.Loader.AssemblyLoadContext` instances.</returns>
  public static IEnumerable<AssemblyLoadContext> All { get; }

  /// <summary>Returns a collection of the `System.Reflection.Assembly` instances loaded in the `System.Runtime.Loader.AssemblyLoadContext`.</summary>
  /// <returns>A collection of the `System.Reflection.Assembly` instances loaded in the `System.Runtime.Loader.AssemblyLoadContext`.</returns>
  public IEnumerable<Assembly> Assemblies { get; }

  /// <summary>Gets the `System.Runtime.Loader.AssemblyLoadContext` set by the most recent call to `System.Runtime.Loader.AssemblyLoadContext.EnterContextualReflection`.</summary>
  /// <returns>The `System.Runtime.Loader.AssemblyLoadContext` set by the most recent call to `System.Runtime.Loader.AssemblyLoadContext.EnterContextualReflection`. This value can be `null`. The value is stored in an `System.Threading.AsyncLocal`, so the value is unique per asynchronous context.</returns>
  public static AssemblyLoadContext CurrentContextualReflectionContext { get; }

  /// <summary>Gets the default `System.Runtime.Loader.AssemblyLoadContext`. The default context contains the main application assembly and its static dependencies.</summary>
  /// <returns>The default assembly load context.</returns>
  public static AssemblyLoadContext Default { get; }

  /// <summary>Gets a value that indicates whether this `System.Runtime.Loader.AssemblyLoadContext` is collectible.</summary>
  /// <returns>`true` if this `System.Runtime.Loader.AssemblyLoadContext` is collectible; otherwise, `false`. If a value is not specified in the constructor, the value is `false`.</returns>
  public bool IsCollectible { get; }

  /// <summary>Get the name of the `System.Runtime.Loader.AssemblyLoadContext`.</summary>
  /// <returns>The name of the `System.Runtime.Loader.AssemblyLoadContext`. Its value can be `null`.</returns>
  public string Name { get; }

  /// <summary>Occurs when the resolution of an assembly fails when attempting to load into this assembly load context.</summary>
  public event Func<AssemblyLoadContext,AssemblyName,Assembly> Resolving;

  /// <summary>Occurs when the resolution of a native library fails.</summary>
  public event Func<Assembly,string,IntPtr> ResolvingUnmanagedDll;

  /// <summary>Occurs when the `System.Runtime.Loader.AssemblyLoadContext` is unloaded.</summary>
  public event Action<AssemblyLoadContext> Unloading;

  /// <summary>Initializes a new instance of the `System.Runtime.Loader.AssemblyLoadContext` class with a name and a value that indicates whether unloading is enabled.</summary>
  /// <param name="name">The value for `System.Runtime.Loader.AssemblyLoadContext.Name` in the new instance. Its value can be `null`.</param>
  /// <param name="isCollectible">`true` to enable `System.Runtime.Loader.AssemblyLoadContext.Unload`; otherwise, `false`. The default value is `false` because there is a performance cost associated with enabling unloading.</param>
  public AssemblyLoadContext(string name, bool isCollectible = false);

  /// <summary>Sets `System.Runtime.Loader.AssemblyLoadContext.CurrentContextualReflectionContext` to `this``System.Runtime.Loader.AssemblyLoadContext`.</summary>
  /// <returns>An object to restore the previous value of `System.Runtime.Loader.AssemblyLoadContext.CurrentContextualReflectionContext`. It is intended to be used as an `System.IDisposable` in a `using` block.</returns>
  public ContextualReflectionScope EnterContextualReflection();

  /// <summary>Sets `System.Runtime.Loader.AssemblyLoadContext.CurrentContextualReflectionContext` to the `System.Runtime.Loader.AssemblyLoadContext` that loaded the assembly.</summary>
  /// <param name="activating">The assembly that is used to determine the requested `System.Runtime.Loader.AssemblyLoadContext` instance.</param>
  /// <returns>An object to restore the previous value of `System.Runtime.Loader.AssemblyLoadContext.CurrentContextualReflectionContext`. It is intended to be used as an `System.IDisposable` in a `using` block.</returns>
  public static ContextualReflectionScope EnterContextualReflection(Assembly activating);

  /// <summary>Gets an `System.Reflection.AssemblyName` for an assembly path.</summary>
  /// <param name="assemblyPath">The path to the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyPath` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The assembly cannot be found.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly is not a valid assembly.</exception>
  /// <returns>An object that contains the fully parsed assembly name for the assembly at `assemblyPath`.</returns>
  public static AssemblyName GetAssemblyName(string assemblyPath);

  /// <summary>Gets the `System.Runtime.Loader.AssemblyLoadContext` containing the specified `System.Reflection.Assembly`.</summary>
  /// <param name="assembly">An assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assembly` is `null`.</exception>
  /// <returns>The assembly load context containing the `assembly`. If the `assembly` is not provided by the runtime, this method returns null.</returns>
  public static AssemblyLoadContext GetLoadContext(Assembly assembly);

  /// <summary>Resolves and loads an assembly given its `System.Reflection.AssemblyName`.</summary>
  /// <param name="assemblyName">The object that describes the assembly to load.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` is not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded that did not match the `assemblyName`.</exception>
  /// <returns>The loaded assembly, or throws.</returns>
  public Assembly LoadFromAssemblyName(AssemblyName assemblyName);

  /// <summary>Loads the contents of an assembly file on the specified path.</summary>
  /// <param name="assemblyPath">The fully qualified path of the file to load.</param>
  /// <exception cref="T:System.ArgumentException">The `assemblyPath` argument is not an absolute path.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `assemblyPath` argument is `null`.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The `assemblyPath` argument is an empty string ("") or does not exist.</exception>
  /// <exception cref="T:System.BadImageFormatException">The `assemblyPath` argument is not a valid assembly.</exception>
  /// <returns>The loaded assembly.</returns>
  public Assembly LoadFromAssemblyPath(string assemblyPath);

  /// <summary>Loads the contents of the native image of a managed assembly file on the specified path.</summary>
  /// <param name="nativeImagePath">The fully qualified path of the file to load.</param>
  /// <param name="assemblyPath">The fully qualified path of the IL version of the file to load, or `null`.</param>
  /// <exception cref="T:System.ArgumentException">The `nativeImagePath` argument is not an absolute path.</exception>
  /// <exception cref="T:System.ArgumentException">The `assemblyPath` argument is not an absolute path.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `nativeImagePath` argument is `null`.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The `nativeImagePath` argument is an empty string ("") or does not exist.</exception>
  /// <exception cref="T:System.BadImageFormatException">The `assemblyPath` argument is not a valid assembly.</exception>
  /// <returns>The loaded assembly.</returns>
  public Assembly LoadFromNativeImagePath(string nativeImagePath, string assemblyPath);

  /// <summary>Loads the assembly with a common object file format (COFF)-based image containing a managed assembly.</summary>
  /// <param name="assembly">A byte array that is a COFF-based image containing a managed assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assembly` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assembly` is not a valid assembly.</exception>
  /// <returns>The loaded assembly.</returns>
  public Assembly LoadFromStream(Stream assembly);

  /// <summary>Loads the assembly with a common object file format (COFF)-based image containing a managed assembly, optionally including symbols for the assembly.</summary>
  /// <param name="assembly">A byte array that is a COFF-based image containing a managed assembly.</param>
  /// <param name="assemblySymbols">A byte array that contains the raw bytes representing the symbols for the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assembly` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assembly` is not a valid assembly.</exception>
  /// <returns>The loaded assembly.</returns>
  public Assembly LoadFromStream(Stream assembly, Stream assemblySymbols);

  /// <summary>Call `AssemblyLoadContext.SetAssemblyLocationOverride(locationOverride)`.</summary>
  public static void SetAssemblyLocationOverride(Func<Assembly,string,string> locationOverride);

  /// <summary>Sets the root path where the optimization profiles for this load context are stored.</summary>
  /// <param name="directoryPath">The full path to the directory where the optimization profiles are stored.</param>
  public void SetProfileOptimizationRoot(string directoryPath);

  /// <summary>Starts the profile optimization for the specified profile.</summary>
  /// <param name="profile">The name of the optimization profile.</param>
  public void StartProfileOptimization(string profile);

  /// <summary>Returns the string representation of this load context.</summary>
  /// <returns>The string representation of this load context.</returns>
  public string ToString();

  /// <summary>Initiates an unload of this `System.Runtime.Loader.AssemblyLoadContext`.</summary>
  /// <exception cref="T:System.InvalidOperationException">Unloading is not allowed.</exception>
  public void Unload();

  /// <summary>Provides a return type used exclusively for `System.Runtime.Loader.AssemblyLoadContext.EnterContextualReflection`. It is intended to be used as an `System.IDisposable` in a `using` block.</summary>
  public struct ContextualReflectionScope {

    /// <summary>Sets `System.Runtime.Loader.AssemblyLoadContext.CurrentContextualReflectionContext` to the value preceding the call to `System.Runtime.Loader.AssemblyLoadContext.EnterContextualReflection` that returned this instance.</summary>
    public void Dispose();
  }
}
