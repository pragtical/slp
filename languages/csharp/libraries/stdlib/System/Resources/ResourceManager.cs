using System.Resources;

/// <summary>Represents a resource manager that provides convenient access to culture-specific resources at run time.</summary>
public class ResourceManager {

  /// <summary>Specifies the version of resource file headers that the current implementation of `System.Resources.ResourceManager` can interpret and produce.</summary>
  public static int HeaderVersionNumber;

  /// <summary>Holds the number used to identify resource files.</summary>
  public static int MagicNumber;

  /// <summary>Gets the root name of the resource files that the `System.Resources.ResourceManager` searches for resources.</summary>
  /// <returns>The root name of the resource files that the `System.Resources.ResourceManager` searches for resources.</returns>
  public string BaseName { get; }

  /// <summary>Gets or sets a value that indicates whether the resource manager allows case-insensitive resource lookups in the `System.Resources.ResourceManager.GetString(System.String)` and `System.Resources.ResourceManager.GetObject(System.String)` methods.</summary>
  /// <returns>`true` to ignore case during resource lookup; otherwise, `false`.</returns>
  public bool IgnoreCase { get; set; }

  /// <summary>Gets the type of the resource set object that the resource manager uses to construct a `System.Resources.ResourceSet` object.</summary>
  /// <returns>The type of the resource set object that the resource manager uses to construct a `System.Resources.ResourceSet` object.</returns>
  public Type ResourceSetType { get; }

  /// <summary>Initializes a new instance of the `System.Resources.ResourceManager` class that looks up resources contained in files with the specified root name in the given assembly.</summary>
  /// <param name="baseName">The root name of the resource file without its extension but including any fully qualified namespace name. For example, the root name for the resource file named MyApplication.MyResource.en-US.resources is MyApplication.MyResource.</param>
  /// <param name="assembly">The main assembly for the resources.</param>
  /// <exception cref="T:System.ArgumentNullException">The `baseName` or `assembly` parameter is `null`.</exception>
  public ResourceManager(string baseName, Assembly assembly);

  /// <summary>Initializes a new instance of the `System.Resources.ResourceManager` class that uses a specified `System.Resources.ResourceSet` class to look up resources contained in files with the specified root name in the given assembly.</summary>
  /// <param name="baseName">The root name of the resource file without its extension but including any fully qualified namespace name. For example, the root name for the resource file named MyApplication.MyResource.en-US.resources is MyApplication.MyResource.</param>
  /// <param name="assembly">The main assembly for the resources.</param>
  /// <param name="usingResourceSet">The type of the custom `System.Resources.ResourceSet` to use. If `null`, the default runtime `System.Resources.ResourceSet` object is used.</param>
  /// <exception cref="T:System.ArgumentException">`usingResourceSet` is not a derived class of `System.Resources.ResourceSet`.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `baseName` or `assembly` parameter is `null`.</exception>
  public ResourceManager(string baseName, Assembly assembly, Type usingResourceSet);

  /// <summary>Initializes a new instance of the `System.Resources.ResourceManager` class that looks up resources in satellite assemblies based on information from the specified type object.</summary>
  /// <param name="resourceSource">A type from which the resource manager derives all information for finding .resources files.</param>
  /// <exception cref="T:System.ArgumentNullException">The `resourceSource` parameter is `null`.</exception>
  public ResourceManager(Type resourceSource);

  /// <summary>Returns a `System.Resources.ResourceManager` object that searches a specific directory instead of an assembly manifest for resources.</summary>
  /// <param name="baseName">The root name of the resources. For example, the root name for the resource file named "MyResource.en-US.resources" is "MyResource".</param>
  /// <param name="resourceDir">The name of the directory to search for the resources. `resourceDir` can be an absolute path or a relative path from the application directory.</param>
  /// <param name="usingResourceSet">The type of the custom `System.Resources.ResourceSet` to use. If `null`, the default runtime `System.Resources.ResourceSet` object is used.</param>
  /// <exception cref="T:System.ArgumentNullException">The `baseName` or `resourceDir` parameter is `null`.</exception>
  /// <returns>A new instance of a resource manager that searches the specified directory instead of an assembly manifest for resources.</returns>
  public static ResourceManager CreateFileBasedResourceManager(string baseName, string resourceDir, Type usingResourceSet);

  /// <summary>Returns the value of the specified non-string resource.</summary>
  /// <param name="name">The name of the resource to get.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Resources.MissingManifestResourceException">No usable set of localized resources has been found, and there are no default culture resources. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <exception cref="T:System.Resources.MissingSatelliteAssemblyException">The default culture's resources reside in a satellite assembly that could not be found. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <returns>The value of the resource localized for the caller's current culture settings. If an appropriate resource set exists but `name` cannot be found, the method returns `null`.</returns>
  public object GetObject(string name);

  /// <summary>Gets the value of the specified non-string resource localized for the specified culture.</summary>
  /// <param name="name">The name of the resource to get.</param>
  /// <param name="culture">The culture for which the resource is localized. If the resource is not localized for this culture, the resource manager uses fallback rules to locate an appropriate resource. If this value is `null`, the `System.Globalization.CultureInfo` object is obtained by using the `System.Globalization.CultureInfo.CurrentUICulture` property.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.Resources.MissingManifestResourceException">No usable set of resources have been found, and there are no default culture resources. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <exception cref="T:System.Resources.MissingSatelliteAssemblyException">The default culture's resources reside in a satellite assembly that could not be found. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <returns>The value of the resource, localized for the specified culture. If an appropriate resource set exists but `name` cannot be found, the method returns `null`.</returns>
  public object GetObject(string name, CultureInfo culture);

  /// <summary>Retrieves the resource set for a particular culture.</summary>
  /// <param name="culture">The culture whose resources are to be retrieved.</param>
  /// <param name="createIfNotExists">`true` to load the resource set, if it has not been loaded yet; otherwise, `false`.</param>
  /// <param name="tryParents">`true` to use resource fallback to load an appropriate resource if the resource set cannot be found; `false` to bypass the resource fallback process.</param>
  /// <exception cref="T:System.ArgumentNullException">The `culture` parameter is `null`.</exception>
  /// <exception cref="T:System.Resources.MissingManifestResourceException">`tryParents` is `true`, no usable set of resources has been found, and there are no default culture resources.</exception>
  /// <returns>The resource set for the specified culture.</returns>
  public ResourceSet GetResourceSet(CultureInfo culture, bool createIfNotExists, bool tryParents);

  /// <summary>Returns an unmanaged memory stream object from the specified resource.</summary>
  /// <param name="name">The name of a resource.</param>
  /// <exception cref="T:System.InvalidOperationException">The value of the specified resource is not a `System.IO.MemoryStream` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Resources.MissingManifestResourceException">No usable set of resources is found, and there are no default resources. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <exception cref="T:System.Resources.MissingSatelliteAssemblyException">The default culture's resources reside in a satellite assembly that could not be found. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <returns>An unmanaged memory stream object that represents a resource.</returns>
  public UnmanagedMemoryStream GetStream(string name);

  /// <summary>Returns an unmanaged memory stream object from the specified resource, using the specified culture.</summary>
  /// <param name="name">The name of a resource.</param>
  /// <param name="culture">The culture to use for the resource lookup. If `culture` is `null`, the culture for the current thread is used.</param>
  /// <exception cref="T:System.InvalidOperationException">The value of the specified resource is not a `System.IO.MemoryStream` object.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.Resources.MissingManifestResourceException">No usable set of resources is found, and there are no default resources. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <exception cref="T:System.Resources.MissingSatelliteAssemblyException">The default culture's resources reside in a satellite assembly that could not be found. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <returns>An unmanaged memory stream object that represents a resource.</returns>
  public UnmanagedMemoryStream GetStream(string name, CultureInfo culture);

  /// <summary>Returns the value of the specified string resource.</summary>
  /// <param name="name">The name of the resource to retrieve.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The value of the specified resource is not a string.</exception>
  /// <exception cref="T:System.Resources.MissingManifestResourceException">No usable set of resources has been found, and there are no resources for the default culture. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <exception cref="T:System.Resources.MissingSatelliteAssemblyException">The default culture's resources reside in a satellite assembly that could not be found. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <returns>The value of the resource localized for the caller's current UI culture, or `null` if `name` cannot be found in a resource set.</returns>
  public string GetString(string name);

  /// <summary>Returns the value of the string resource localized for the specified culture.</summary>
  /// <param name="name">The name of the resource to retrieve.</param>
  /// <param name="culture">An object that represents the culture for which the resource is localized.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The value of the specified resource is not a string.</exception>
  /// <exception cref="T:System.Resources.MissingManifestResourceException">No usable set of resources has been found, and there are no resources for a default culture. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <exception cref="T:System.Resources.MissingSatelliteAssemblyException">The default culture's resources reside in a satellite assembly that could not be found. For information about how to handle this exception, see the "Handling MissingManifestResourceException and MissingSatelliteAssemblyException Exceptions" section in the `System.Resources.ResourceManager` class topic.</exception>
  /// <returns>The value of the resource localized for the specified culture, or `null` if `name` cannot be found in a resource set.</returns>
  public string GetString(string name, CultureInfo culture);

  /// <summary>Tells the resource manager to call the `System.Resources.ResourceSet.Close` method on all `System.Resources.ResourceSet` objects and release all resources.</summary>
  public void ReleaseAllResources();
}
