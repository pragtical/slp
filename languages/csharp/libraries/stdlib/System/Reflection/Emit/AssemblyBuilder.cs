using System.Reflection.Emit;

/// <summary>Defines and represents a dynamic assembly.</summary>
public class AssemblyBuilder : Assembly {

  /// <summary>Gets the location of the assembly, as specified originally (such as in an `System.Reflection.AssemblyName` object).</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The location of the assembly, as specified originally.</returns>
  public string CodeBase { get; }

  /// <summary>Returns the entry point of this assembly.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The entry point of this assembly.</returns>
  public MethodInfo EntryPoint { get; }

  /// <summary>Gets the display name of the current dynamic assembly.</summary>
  /// <returns>The display name of the dynamic assembly.</returns>
  public string FullName { get; }

  /// <summary>Gets the host context where the dynamic assembly is being created.</summary>
  /// <returns>A value that indicates the host context where the dynamic assembly is being created.</returns>
  public long HostContext { get; }

  /// <summary>Gets a value that indicates whether this dynamic assembly is held in a collectible `System.Runtime.Loader.AssemblyLoadContext`.</summary>
  /// <returns>`true` if this dynamic assembly is held in a collectible `System.Runtime.Loader.AssemblyLoadContext`; otherwise, `false`.</returns>
  public bool IsCollectible { get; }

  /// <summary>Gets a value that indicates that the current assembly is a dynamic assembly.</summary>
  /// <returns>Always `true`.</returns>
  public bool IsDynamic { get; }

  /// <summary>Gets the location, in codebase format, of the loaded file that contains the manifest if it is not shadow-copied.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The location of the loaded file that contains the manifest. If the loaded file has been shadow-copied, the `Location` is that of the file before being shadow-copied.</returns>
  public string Location { get; }

  /// <summary>Gets the module in the current `System.Reflection.Emit.AssemblyBuilder` that contains the assembly manifest.</summary>
  /// <returns>The manifest module.</returns>
  public Module ManifestModule { get; }

  /// <summary>Gets a value indicating whether the dynamic assembly is in the reflection-only context.</summary>
  /// <returns>`true` if the dynamic assembly is in the reflection-only context; otherwise, `false`.</returns>
  public bool ReflectionOnly { get; }

  /// <summary>Defines a dynamic assembly that has the specified name and access rights.</summary>
  /// <param name="name">The name of the assembly.</param>
  /// <param name="access">The access rights of the assembly.</param>
  /// <returns>An object that represents the new assembly.</returns>
  public static AssemblyBuilder DefineDynamicAssembly(AssemblyName name, AssemblyBuilderAccess access);

  /// <summary>Defines a dynamic assembly that has the specified name, access rights, and attributes.</summary>
  /// <param name="name">The name of the assembly.</param>
  /// <param name="access">The access rights of the assembly.</param>
  /// <param name="assemblyAttributes">A collection that contains the attributes of the assembly.</param>
  /// <returns>An object that represents the new assembly.</returns>
  public static AssemblyBuilder DefineDynamicAssembly(AssemblyName name, AssemblyBuilderAccess access, IEnumerable<CustomAttributeBuilder> assemblyAttributes);

  /// <summary>Defines a named transient dynamic module in this assembly.</summary>
  /// <param name="name">The name of the dynamic module.</param>
  /// <exception cref="T:System.ArgumentException">`name` begins with white space. -or- The length of `name` is zero. -or- The length of `name` is greater than the system-defined maximum length. -or- .NET Framework only: A module with the same `name` has already been defined in this assembly.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">.NET Core and .NET 5+ only: A dynamic module has already been defined in this assembly.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ExecutionEngineException">The assembly for default symbol writer cannot be loaded. -or- The type that implements the default symbol writer interface cannot be found.</exception>
  /// <returns>A `System.Reflection.Emit.ModuleBuilder` representing the defined dynamic module.</returns>
  public ModuleBuilder DefineDynamicModule(string name);

  /// <summary>Returns a value that indicates whether this instance is equal to the specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns all the custom attributes that have been applied to the current `System.Reflection.Emit.AssemblyBuilder`.</summary>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <returns>An array that contains the custom attributes; the array is empty if there are no attributes.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns all the custom attributes that have been applied to the current `System.Reflection.Emit.AssemblyBuilder`, and that derive from a specified attribute type.</summary>
  /// <param name="attributeType">The base type from which attributes derive.</param>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not a `System.Type` object supplied by the runtime. For example, `attributeType` is a `System.Reflection.Emit.TypeBuilder` object.</exception>
  /// <returns>An array that contains the custom attributes that are derived at any level from `attributeType`; the array is empty if there are no such attributes.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns `System.Reflection.CustomAttributeData` objects that contain information about the attributes that have been applied to the current `System.Reflection.Emit.AssemblyBuilder`.</summary>
  /// <returns>A generic list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the current module.</returns>
  public IList<CustomAttributeData> GetCustomAttributesData();

  /// <summary>Returns the dynamic module with the specified name.</summary>
  /// <param name="name">The name of the requested dynamic module.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A ModuleBuilder object representing the requested dynamic module.</returns>
  public ModuleBuilder GetDynamicModule(string name);

  /// <summary>Gets the exported types defined in this assembly.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of `System.Type` containing the exported types defined in this assembly.</returns>
  public Type[] GetExportedTypes();

  /// <summary>Gets a `System.IO.FileStream` for the specified file in the file table of the manifest of this assembly.</summary>
  /// <param name="name">The name of the specified file.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A `System.IO.FileStream` for the specified file, or `null`, if the file is not found.</returns>
  public FileStream GetFile(string name);

  /// <summary>Gets the files in the file table of an assembly manifest, specifying whether to include resource modules.</summary>
  /// <param name="getResourceModules">`true` to include resource modules; otherwise, `false`.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of `System.IO.FileStream` objects.</returns>
  public FileStream[] GetFiles(bool getResourceModules);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns all the loaded modules that are part of this assembly, and optionally includes resource modules.</summary>
  /// <param name="getResourceModules">`true` to include resource modules; otherwise, `false`.</param>
  /// <returns>The loaded modules that are part of this assembly.</returns>
  public Module[] GetLoadedModules(bool getResourceModules);

  /// <summary>Returns information about how the given resource has been persisted.</summary>
  /// <param name="resourceName">The name of the resource.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>`System.Reflection.ManifestResourceInfo` populated with information about the resource's topology, or `null` if the resource is not found.</returns>
  public ManifestResourceInfo GetManifestResourceInfo(string resourceName);

  /// <summary>Loads the specified manifest resource from this assembly.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not supported on a dynamic assembly. To get the manifest resource names, use `System.Reflection.Assembly.GetManifestResourceNames`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `String` containing the names of all the resources.</returns>
  public string[] GetManifestResourceNames();

  /// <summary>Loads the specified manifest resource from this assembly.</summary>
  /// <param name="name">The name of the manifest resource being requested.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A `System.IO.Stream` representing this manifest resource.</returns>
  public Stream GetManifestResourceStream(string name);

  /// <summary>Loads the specified manifest resource, scoped by the namespace of the specified type, from this assembly.</summary>
  /// <param name="type">The type whose namespace is used to scope the manifest resource name.</param>
  /// <param name="name">The name of the manifest resource being requested.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>A `System.IO.Stream` representing this manifest resource.</returns>
  public Stream GetManifestResourceStream(Type type, string name);

  /// <summary>Gets the specified module in this assembly.</summary>
  /// <param name="name">The name of the requested module.</param>
  /// <returns>The module being requested, or `null` if the module is not found.</returns>
  public Module GetModule(string name);

  /// <summary>Gets all the modules that are part of this assembly, and optionally includes resource modules.</summary>
  /// <param name="getResourceModules">`true` to include resource modules; otherwise, `false`.</param>
  /// <returns>The modules that are part of this assembly.</returns>
  public Module[] GetModules(bool getResourceModules);

  /// <summary>Gets the `System.Reflection.AssemblyName` that was specified when the current dynamic assembly was created, and sets the code base as specified.</summary>
  /// <param name="copiedName">`true` to set the code base to the location of the assembly after it is shadow-copied; `false` to set the code base to the original location.</param>
  /// <returns>The name of the dynamic assembly.</returns>
  public AssemblyName GetName(bool copiedName);

  /// <summary>Gets an incomplete list of `System.Reflection.AssemblyName` objects for the assemblies that are referenced by this `System.Reflection.Emit.AssemblyBuilder`.</summary>
  /// <returns>An array of assembly names for the referenced assemblies. This array is not a complete list.</returns>
  public AssemblyName[] GetReferencedAssemblies();

  /// <summary>Gets the satellite assembly for the specified culture.</summary>
  /// <param name="culture">The specified culture.</param>
  /// <exception cref="T:System.ArgumentNullException">`culture` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The assembly cannot be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The satellite assembly with a matching file name was found, but the `CultureInfo` did not match the one specified.</exception>
  /// <exception cref="T:System.BadImageFormatException">The satellite assembly is not a valid assembly.</exception>
  /// <returns>The specified satellite assembly.</returns>
  public Assembly GetSatelliteAssembly(CultureInfo culture);

  /// <summary>Gets the specified version of the satellite assembly for the specified culture.</summary>
  /// <param name="culture">The specified culture.</param>
  /// <param name="version">The version of the satellite assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`culture` is `null`.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The satellite assembly with a matching file name was found, but the `CultureInfo` or the version did not match the one specified.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The assembly cannot be found.</exception>
  /// <exception cref="T:System.BadImageFormatException">The satellite assembly is not a valid assembly.</exception>
  /// <returns>The specified satellite assembly.</returns>
  public Assembly GetSatelliteAssembly(CultureInfo culture, Version version);

  /// <summary>Gets the specified type from the types that have been defined and created in the current `System.Reflection.Emit.AssemblyBuilder`.</summary>
  /// <param name="name">The name of the type to search for.</param>
  /// <param name="throwOnError">`true` to throw an exception if the type is not found; otherwise, `false`.</param>
  /// <param name="ignoreCase">`true` to ignore the case of the type name when searching; otherwise, `false`.</param>
  /// <returns>The specified type, or `null` if the type is not found or has not been created yet.</returns>
  public Type GetType(string name, bool throwOnError, bool ignoreCase);

  /// <summary>Returns a value that indicates whether one or more instances of the specified attribute type is applied to this member.</summary>
  /// <param name="attributeType">The type of attribute to test for.</param>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <returns>`true` if one or more instances of `attributeType` is applied to this dynamic assembly; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Set a custom attribute on this assembly using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.ArgumentException">`con` is not a `RuntimeConstructorInfo` object.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Set a custom attribute on this assembly using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class to define the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);
}
