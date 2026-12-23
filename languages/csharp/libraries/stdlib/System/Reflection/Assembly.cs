using System.Reflection;

/// <summary>Represents an assembly, which is a reusable, versionable, and self-describing building block of a common language runtime application.</summary>
public class Assembly {

  /// <summary>Gets the location of the assembly as specified originally, for example, in an `System.Reflection.AssemblyName` object.</summary>
  /// <exception cref="T:System.NotImplementedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>The location of the assembly as specified originally.</returns>
  public string CodeBase { get; }

  /// <summary>Gets a collection that contains this assembly's custom attributes.</summary>
  /// <returns>A collection that contains this assembly's custom attributes.</returns>
  public IEnumerable<CustomAttributeData> CustomAttributes { get; }

  /// <summary>Gets a collection of the types defined in this assembly.</summary>
  /// <returns>A collection of the types defined in this assembly.</returns>
  public IEnumerable<TypeInfo> DefinedTypes { get; }

  /// <summary>Gets the entry point of this assembly.</summary>
  /// <returns>An object that represents the entry point of this assembly. If no entry point is found (for example, the assembly is a DLL), `null` is returned.</returns>
  public MethodInfo EntryPoint { get; }

  /// <summary>Gets the URI, including escape characters, that represents the codebase.</summary>
  /// <returns>A URI with escape characters.</returns>
  public string EscapedCodeBase { get; }

  /// <summary>Gets a collection of the public types defined in this assembly that are visible outside the assembly.</summary>
  /// <returns>A collection of the public types defined in this assembly that are visible outside the assembly.</returns>
  public IEnumerable<Type> ExportedTypes { get; }

  /// <summary>Gets the display name of the assembly.</summary>
  /// <returns>The display name of the assembly.</returns>
  public string FullName { get; }

  /// <summary>Gets a value indicating whether the assembly was loaded from the global assembly cache (.NET Framework only).</summary>
  /// <returns>.NET Framework only: `true` if the assembly was loaded from the global assembly cache; otherwise, `false`. .NET Core and .NET 5 and later: `false` in all cases.</returns>
  public bool GlobalAssemblyCache { get; }

  /// <summary>Gets the host context with which the assembly was loaded.</summary>
  /// <returns>An `System.Int64` value that indicates the host context with which the assembly was loaded, if any.</returns>
  public long HostContext { get; }

  /// <summary>Gets a string representing the version of the common language runtime (CLR) saved in the file containing the manifest.</summary>
  /// <returns>The CLR version folder name. This is not a full path.</returns>
  public string ImageRuntimeVersion { get; }

  /// <summary>Gets a value that indicates whether this assembly is held in a collectible `System.Runtime.Loader.AssemblyLoadContext`.</summary>
  /// <returns>`true` if this assembly is held in a collectible `System.Runtime.Loader.AssemblyLoadContext`; otherwise, `false`.</returns>
  public bool IsCollectible { get; }

  /// <summary>Gets a value that indicates whether the current assembly was generated dynamically in the current process by using reflection emit.</summary>
  /// <returns>`true` if the current assembly was generated dynamically in the current process; otherwise, `false`.</returns>
  public bool IsDynamic { get; }

  /// <summary>Gets a value that indicates whether the current assembly is loaded with full trust.</summary>
  /// <returns>.NET Framework only: `true` if the current assembly is loaded with full trust; otherwise, `false`. .NET Core and .NET 5+: `true` in all cases.</returns>
  public bool IsFullyTrusted { get; }

  /// <summary>Gets the full path or UNC location of the loaded file that contains the manifest.</summary>
  /// <exception cref="T:System.NotSupportedException">The current assembly is a dynamic assembly, represented by an `System.Reflection.Emit.AssemblyBuilder` object.</exception>
  /// <returns>The location of the loaded file that contains the manifest. If the assembly is loaded from a byte array, such as when using `System.Reflection.Assembly.Load(System.Byte[])`, the value returned is an empty string ("").</returns>
  public string Location { get; }

  /// <summary>Gets the module that contains the manifest for the current assembly.</summary>
  /// <returns>The module that contains the manifest for the assembly.</returns>
  public Module ManifestModule { get; }

  /// <summary>Gets a collection that contains the modules in this assembly.</summary>
  /// <returns>A collection that contains the modules in this assembly.</returns>
  public IEnumerable<Module> Modules { get; }

  /// <summary>Gets a `System.Boolean` value indicating whether this assembly was loaded into the reflection-only context.</summary>
  /// <returns>`true` if the assembly was loaded into the reflection-only context, rather than the execution context; otherwise, `false`.</returns>
  public bool ReflectionOnly { get; }

  /// <summary>Gets a value that indicates which set of security rules the common language runtime (CLR) enforces for this assembly.</summary>
  /// <returns>The security rule set that the CLR enforces for this assembly.</returns>
  public SecurityRuleSet SecurityRuleSet { get; }

  /// <summary>Occurs when the common language runtime class loader cannot resolve a reference to an internal module of an assembly through normal means.</summary>
  public event ModuleResolveEventHandler ModuleResolve;

  /// <summary>Locates the specified type from this assembly and creates an instance of it using the system activator, using case-sensitive search.</summary>
  /// <param name="typeName">The `System.Type.FullName` of the type to locate.</param>
  /// <exception cref="T:System.ArgumentException">`typeName` is an empty string ("") or a string beginning with a null character. -or- The current assembly was loaded into the reflection-only context.</exception>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching constructor was found.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`typeName` requires a dependent assembly that could not be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`typeName` requires a dependent assembly that was found but could not be loaded. -or- The current assembly was loaded into the reflection-only context, and `typeName` requires a dependent assembly that was not preloaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`typeName` requires a dependent assembly, but the file is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>An instance of the specified type created with the parameterless constructor; or `null` if `typeName` is not found. The type is resolved using the default binder, without specifying culture or activation attributes, and with `System.Reflection.BindingFlags` set to `Public` or `Instance`.</returns>
  public object CreateInstance(string typeName);

  /// <summary>Locates the specified type from this assembly and creates an instance of it using the system activator, with optional case-sensitive search.</summary>
  /// <param name="typeName">The `System.Type.FullName` of the type to locate.</param>
  /// <param name="ignoreCase">`true` to ignore the case of the type name; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`typeName` is an empty string ("") or a string beginning with a null character. -or- The current assembly was loaded into the reflection-only context.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching constructor was found.</exception>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`typeName` requires a dependent assembly that could not be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`typeName` requires a dependent assembly that was found but could not be loaded. -or- The current assembly was loaded into the reflection-only context, and `typeName` requires a dependent assembly that was not preloaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`typeName` requires a dependent assembly, but the file is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>An instance of the specified type created with the parameterless constructor; or `null` if `typeName` is not found. The type is resolved using the default binder, without specifying culture or activation attributes, and with `System.Reflection.BindingFlags` set to `Public` or `Instance`.</returns>
  public object CreateInstance(string typeName, bool ignoreCase);

  /// <summary>Locates the specified type from this assembly and creates an instance of it using the system activator, with optional case-sensitive search and having the specified culture, arguments, and binding and activation attributes.</summary>
  /// <param name="typeName">The `System.Type.FullName` of the type to locate.</param>
  /// <param name="ignoreCase">`true` to ignore the case of the type name; otherwise, `false`.</param>
  /// <param name="bindingAttr">A bitmask that affects the way in which the search is conducted. The value is a combination of bit flags from `System.Reflection.BindingFlags`.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `MemberInfo` objects via reflection. If `binder` is `null`, the default binder is used.</param>
  /// <param name="args">An array that contains the arguments to be passed to the constructor. This array of arguments must match in number, order, and type the parameters of the constructor to be invoked. If the parameterless constructor is desired, `args` must be an empty array or `null`.</param>
  /// <param name="culture">An instance of `CultureInfo` used to govern the coercion of types. If this is `null`, the `System.Globalization.CultureInfo` for the current thread is used. (This is necessary to convert a string that represents 1000 to a `System.Double` value, for example, since 1000 is represented differently by different cultures.)</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. Typically, an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentException">`typeName` is an empty string ("") or a string beginning with a null character. -or- The current assembly was loaded into the reflection-only context.</exception>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching constructor was found.</exception>
  /// <exception cref="T:System.NotSupportedException">A non-empty activation attributes array is passed to a type that does not inherit from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`typeName` requires a dependent assembly that could not be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`typeName` requires a dependent assembly that was found but could not be loaded. -or- The current assembly was loaded into the reflection-only context, and `typeName` requires a dependent assembly that was not preloaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`typeName` requires a dependent assembly, but the file is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>An instance of the specified type, or `null` if `typeName` is not found. The supplied arguments are used to resolve the type, and to bind the constructor that is used to create the instance.</returns>
  public object CreateInstance(string typeName, bool ignoreCase, BindingFlags bindingAttr, Binder binder, object[] args, CultureInfo culture, object[] activationAttributes);

  /// <summary>Creates the name of a type qualified by the display name of its assembly.</summary>
  /// <param name="assemblyName">The display name of an assembly.</param>
  /// <param name="typeName">The full name of a type.</param>
  /// <returns>The full name of the type qualified by the display name of the assembly.</returns>
  public static string CreateQualifiedName(string assemblyName, string typeName);

  /// <summary>Determines whether this assembly and the specified object are equal.</summary>
  /// <param name="o">The object to compare with this instance.</param>
  /// <returns>`true` if `o` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Gets the currently loaded assembly in which the specified type is defined.</summary>
  /// <param name="type">An object representing a type in the assembly that will be returned.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>The assembly in which the specified type is defined.</returns>
  public static Assembly GetAssembly(Type type);

  /// <summary>Returns the `System.Reflection.Assembly` of the method that invoked the currently executing method.</summary>
  /// <returns>The `Assembly` object of the method that invoked the currently executing method.</returns>
  public static Assembly GetCallingAssembly();

  /// <summary>Gets all the custom attributes for this assembly.</summary>
  /// <param name="inherit">This argument is ignored for objects of type `System.Reflection.Assembly`.</param>
  /// <returns>An array that contains the custom attributes for this assembly.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Gets the custom attributes for this assembly as specified by type.</summary>
  /// <param name="attributeType">The type for which the custom attributes are to be returned.</param>
  /// <param name="inherit">This argument is ignored for objects of type `System.Reflection.Assembly`.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not a runtime type.</exception>
  /// <returns>An array that contains the custom attributes for this assembly as specified by `attributeType`.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns information about the attributes that have been applied to the current `System.Reflection.Assembly`, expressed as `System.Reflection.CustomAttributeData` objects.</summary>
  /// <returns>A generic list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the current assembly.</returns>
  public IList<CustomAttributeData> GetCustomAttributesData();

  /// <summary>Gets the entry assembly for the running application.</summary>
  /// <returns>The entry assembly for the running application. Can return `null` when called from unmanaged code.</returns>
  public static Assembly GetEntryAssembly();

  /// <summary>Gets the assembly that contains the code that is currently executing.</summary>
  /// <returns>The assembly that contains the code that is currently executing.</returns>
  public static Assembly GetExecutingAssembly();

  /// <summary>Gets the public types defined in this assembly that are visible outside the assembly.</summary>
  /// <exception cref="T:System.NotSupportedException">The assembly is a dynamic assembly.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">Unable to load a dependent assembly.</exception>
  /// <returns>An array that represents the types defined in this assembly that are visible outside the assembly.</returns>
  public Type[] GetExportedTypes();

  /// <summary>Gets a `System.IO.FileStream` for the specified file in the file table of the manifest of this assembly.</summary>
  /// <param name="name">The name of the specified file. Do not include the path to the file.</param>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `name` parameter is an empty string ("").</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`name` was not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`name` is not a valid assembly.</exception>
  /// <returns>A stream that contains the specified file, or `null` if the file is not found.</returns>
  public FileStream GetFile(string name);

  /// <summary>Gets the files in the file table of an assembly manifest.</summary>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">A file was not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">A file was not a valid assembly.</exception>
  /// <returns>An array of streams that contain the files.</returns>
  public FileStream[] GetFiles();

  /// <summary>Gets the files in the file table of an assembly manifest, specifying whether to include resource modules.</summary>
  /// <param name="getResourceModules">`true` to include resource modules; otherwise, `false`.</param>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">A file was not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">A file was not a valid assembly.</exception>
  /// <returns>An array of streams that contain the files.</returns>
  public FileStream[] GetFiles(bool getResourceModules);

  /// <summary>Call `GetForwardedTypes()` to obtain a `Type[]` value.</summary>
  public Type[] GetForwardedTypes();

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Gets all the loaded modules that are part of this assembly.</summary>
  /// <returns>An array of modules.</returns>
  public Module[] GetLoadedModules();

  /// <summary>Gets all the loaded modules that are part of this assembly, specifying whether to include resource modules.</summary>
  /// <param name="getResourceModules">`true` to include resource modules; otherwise, `false`.</param>
  /// <returns>An array of modules.</returns>
  public Module[] GetLoadedModules(bool getResourceModules);

  /// <summary>Returns information about how the given resource has been persisted.</summary>
  /// <param name="resourceName">The case-sensitive name of the resource.</param>
  /// <exception cref="T:System.ArgumentNullException">`resourceName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `resourceName` parameter is an empty string ("").</exception>
  /// <returns>An object that is populated with information about the resource's topology, or `null` if the resource is not found.</returns>
  public ManifestResourceInfo GetManifestResourceInfo(string resourceName);

  /// <summary>Returns the names of all the resources in this assembly.</summary>
  /// <returns>An array that contains the names of all the resources.</returns>
  public string[] GetManifestResourceNames();

  /// <summary>Loads the specified manifest resource from this assembly.</summary>
  /// <param name="name">The case-sensitive name of the manifest resource being requested.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `name` parameter is an empty string ("").</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.IO.IOException`, instead.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`name` was not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`name` is not a valid assembly.</exception>
  /// <exception cref="T:System.NotImplementedException">Resource length is greater than `System.Int64.MaxValue`.</exception>
  /// <returns>The manifest resource; or `null` if no resources were specified during compilation or if the resource is not visible to the caller.</returns>
  public Stream GetManifestResourceStream(string name);

  /// <summary>Loads the specified manifest resource, scoped by the namespace of the specified type, from this assembly.</summary>
  /// <param name="type">The type whose namespace is used to scope the manifest resource name.</param>
  /// <param name="name">The case-sensitive name of the manifest resource being requested.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `name` parameter is an empty string ("").</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`name` was not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`name` is not a valid assembly.</exception>
  /// <exception cref="T:System.NotImplementedException">Resource length is greater than `System.Int64.MaxValue`.</exception>
  /// <returns>The manifest resource; or `null` if no resources were specified during compilation or if the resource is not visible to the caller.</returns>
  public Stream GetManifestResourceStream(Type type, string name);

  /// <summary>Gets the specified module in this assembly.</summary>
  /// <param name="name">The name of the module being requested.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `name` parameter is an empty string ("").</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`name` was not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`name` is not a valid assembly.</exception>
  /// <returns>The module being requested, or `null` if the module is not found.</returns>
  public Module GetModule(string name);

  /// <summary>Gets all the modules that are part of this assembly.</summary>
  /// <exception cref="T:System.IO.FileNotFoundException">The module to be loaded does not specify a file name extension.</exception>
  /// <returns>An array of modules.</returns>
  public Module[] GetModules();

  /// <summary>Gets all the modules that are part of this assembly, specifying whether to include resource modules.</summary>
  /// <param name="getResourceModules">`true` to include resource modules; otherwise, `false`.</param>
  /// <returns>An array of modules.</returns>
  public Module[] GetModules(bool getResourceModules);

  /// <summary>Gets an `System.Reflection.AssemblyName` for this assembly.</summary>
  /// <returns>An object that contains the fully parsed display name for this assembly.</returns>
  public AssemblyName GetName();

  /// <summary>Gets an `System.Reflection.AssemblyName` for this assembly, setting the codebase as specified by `copiedName`.</summary>
  /// <param name="copiedName">`true` to set the `System.Reflection.Assembly.CodeBase` to the location of the assembly after it was shadow copied; `false` to set `System.Reflection.Assembly.CodeBase` to the original location.</param>
  /// <returns>An object that contains the fully parsed display name for this assembly.</returns>
  public AssemblyName GetName(bool copiedName);

  /// <summary>Gets serialization information with all of the data needed to reinstantiate this assembly.</summary>
  /// <param name="info">The object to be populated with serialization information.</param>
  /// <param name="context">The destination context of the serialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Gets the `System.Reflection.AssemblyName` objects for all the assemblies referenced by this assembly.</summary>
  /// <returns>An array that contains the fully parsed display names of all the assemblies referenced by this assembly.</returns>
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

  /// <summary>Gets the `System.Type` object with the specified name in the assembly instance.</summary>
  /// <param name="name">The full name of the type.</param>
  /// <exception cref="T:System.ArgumentException">`name` is invalid.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`name` requires a dependent assembly that could not be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`name` requires a dependent assembly that was found but could not be loaded. -or- The current assembly was loaded into the reflection-only context, and `name` requires a dependent assembly that was not preloaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`name` requires a dependent assembly, but the file is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>An object that represents the specified class, or `null` if the class is not found.</returns>
  public Type GetType(string name);

  /// <summary>Gets the `System.Type` object with the specified name in the assembly instance and optionally throws an exception if the type is not found.</summary>
  /// <param name="name">The full name of the type.</param>
  /// <param name="throwOnError">`true` to throw an exception if the type is not found; `false` to return `null`.</param>
  /// <exception cref="T:System.ArgumentException">`name` is invalid. -or- The length of `name` exceeds 1024 characters.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.TypeLoadException">`throwOnError` is `true`, and the type cannot be found.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`name` requires a dependent assembly that could not be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`name` requires a dependent assembly that was found but could not be loaded. -or- The current assembly was loaded into the reflection-only context, and `name` requires a dependent assembly that was not preloaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`name` requires a dependent assembly, but the file is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>An object that represents the specified class.</returns>
  public Type GetType(string name, bool throwOnError);

  /// <summary>Gets the `System.Type` object with the specified name in the assembly instance, with the options of ignoring the case, and of throwing an exception if the type is not found.</summary>
  /// <param name="name">The full name of the type.</param>
  /// <param name="throwOnError">`true` to throw an exception if the type is not found; `false` to return `null`.</param>
  /// <param name="ignoreCase">`true` to ignore the case of the type name; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`name` is invalid. -or- The length of `name` exceeds 1024 characters.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.TypeLoadException">`throwOnError` is `true`, and the type cannot be found.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`name` requires a dependent assembly that could not be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`name` requires a dependent assembly that was found but could not be loaded. -or- The current assembly was loaded into the reflection-only context, and `name` requires a dependent assembly that was not preloaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`name` requires a dependent assembly, but the file is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>An object that represents the specified class.</returns>
  public Type GetType(string name, bool throwOnError, bool ignoreCase);

  /// <summary>Gets all types defined in this assembly.</summary>
  /// <exception cref="T:System.Reflection.ReflectionTypeLoadException">The assembly contains one or more types that cannot be loaded. The array returned by the `System.Reflection.ReflectionTypeLoadException.Types` property of this exception contains a `System.Type` object for each type that was loaded and `null` for each type that could not be loaded, while the `System.Reflection.ReflectionTypeLoadException.LoaderExceptions` property contains an exception for each type that could not be loaded.</exception>
  /// <returns>An array that contains all the types that are defined in this assembly.</returns>
  public Type[] GetTypes();

  /// <summary>Indicates whether or not a specified attribute has been applied to the assembly.</summary>
  /// <param name="attributeType">The type of the attribute to be checked for this assembly.</param>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` uses an invalid type.</exception>
  /// <returns>`true` if the attribute has been applied to the assembly; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Loads the assembly with a common object file format (COFF)-based image containing an emitted assembly.</summary>
  /// <param name="rawAssembly">A byte array that is a COFF-based image containing an emitted assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`rawAssembly` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`rawAssembly` is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly Load(byte[] rawAssembly);

  /// <summary>Loads the assembly with a common object file format (COFF)-based image containing an emitted assembly, optionally including symbols for the assembly.</summary>
  /// <param name="rawAssembly">A byte array that is a COFF-based image containing an emitted assembly.</param>
  /// <param name="rawSymbolStore">A byte array that contains the raw bytes representing the symbols for the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`rawAssembly` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`rawAssembly` is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly Load(byte[] rawAssembly, byte[] rawSymbolStore);

  /// <summary>Loads an assembly given its `System.Reflection.AssemblyName`.</summary>
  /// <param name="assemblyRef">The object that describes the assembly to be loaded.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyRef` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyRef` is not found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded. -or- .NET Framework only: `assemblyRef` specifies a location that is disabled based on &lt;loadFromRemoteSources&gt;. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.IO.IOException`, instead.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyRef` is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly Load(AssemblyName assemblyRef);

  /// <summary>Loads an assembly with the specified name.</summary>
  /// <param name="assemblyString">The long or short form of the assembly name.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyString` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`assemblyString` is a zero-length string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyString` is not found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyString` is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly Load(string assemblyString);

  /// <summary>Loads the contents of an assembly file on the specified path.</summary>
  /// <param name="path">The fully qualified path of the file to load.</param>
  /// <exception cref="T:System.ArgumentException">The `path` argument is not an absolute path.</exception>
  /// <exception cref="T:System.ArgumentNullException">The `path` parameter is `null`.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded. -or- .NET Framework only: `path` specifies a location that is disabled based on &lt;loadFromRemoteSources&gt;.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The `path` parameter is an empty string ("") or does not exist.</exception>
  /// <exception cref="T:System.BadImageFormatException">`path` is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly LoadFile(string path);

  /// <summary>Loads an assembly given its file name or path.</summary>
  /// <param name="assemblyFile">The name or path of the file that contains the manifest of the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found, or the module you are trying to load does not specify a filename extension.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded. -or- .NET Framework only: `assemblyFile` specifies a location that is disabled based on &lt;loadFromRemoteSources&gt;.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime; for example, a 32-bit assembly in a 64-bit process.</exception>
  /// <exception cref="T:System.Security.SecurityException">A codebase that does not start with "file://" was specified without the required `System.Net.WebPermission`.</exception>
  /// <exception cref="T:System.ArgumentException">The `assemblyFile` parameter is an empty string ("").</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The assembly name exceeds the system-defined maximum length.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly LoadFrom(string assemblyFile);

  /// <summary>Loads an assembly given its file name or path, hash value, and hash algorithm.</summary>
  /// <param name="assemblyFile">The name or path of the file that contains the manifest of the assembly.</param>
  /// <param name="hashValue">The value of the computed hash code.</param>
  /// <param name="hashAlgorithm">The hash algorithm used for hashing files and for generating the strong name.</param>
  /// <exception cref="T:System.NotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found, or the module you are trying to load does not specify a file name extension.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded. -or- `assemblyFile` specifies a location that is disabled based on &lt;loadFromRemoteSources&gt;.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime; for example, a 32-bit assembly in a 64-bit process.</exception>
  /// <exception cref="T:System.Security.SecurityException">A codebase that does not start with "file://" was specified without the required `System.Net.WebPermission`.</exception>
  /// <exception cref="T:System.ArgumentException">The `assemblyFile` parameter is an empty string ("").</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The assembly name exceeds the system-defined maximum length.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly LoadFrom(string assemblyFile, byte[] hashValue, AssemblyHashAlgorithm hashAlgorithm);

  /// <summary>Loads the module, internal to this assembly, with a common object file format (COFF)-based image containing an emitted module, or a resource file.</summary>
  /// <param name="moduleName">The name of the module. This string must correspond to a file name in this assembly's manifest.</param>
  /// <param name="rawModule">A byte array that is a COFF-based image containing an emitted module, or a resource.</param>
  /// <exception cref="T:System.ArgumentNullException">`moduleName` or `rawModule` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`moduleName` does not match a file entry in this assembly's manifest.</exception>
  /// <exception cref="T:System.BadImageFormatException">`rawModule` is not a valid module.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <returns>The loaded module.</returns>
  public Module LoadModule(string moduleName, byte[] rawModule);

  /// <summary>Loads the module, internal to this assembly, with a common object file format (COFF)-based image containing an emitted module, or a resource file. The raw bytes representing the symbols for the module are also loaded.</summary>
  /// <param name="moduleName">The name of the module. This string must correspond to a file name in this assembly's manifest.</param>
  /// <param name="rawModule">A byte array that is a COFF-based image containing an emitted module, or a resource.</param>
  /// <param name="rawSymbolStore">A byte array containing the raw bytes representing the symbols for the module. Must be `null` if this is a resource file.</param>
  /// <exception cref="T:System.ArgumentNullException">`moduleName` or `rawModule` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`moduleName` does not match a file entry in this assembly's manifest.</exception>
  /// <exception cref="T:System.BadImageFormatException">`rawModule` is not a valid module.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <returns>The loaded module.</returns>
  public Module LoadModule(string moduleName, byte[] rawModule, byte[] rawSymbolStore);

  /// <summary>Loads an assembly from the application directory or from the global assembly cache using a partial name.</summary>
  /// <param name="partialName">The display name of the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">The `partialName` parameter is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly is not a valid assembly for the currently loaded runtime.</exception>
  /// <returns>The loaded assembly. If `partialName` is not found, this method returns `null`.</returns>
  public static Assembly LoadWithPartialName(string partialName);

  /// <summary>Loads the assembly from a common object file format (COFF)-based image containing an emitted assembly. The assembly is loaded into the reflection-only context of the caller's application domain.</summary>
  /// <param name="rawAssembly">A byte array that is a COFF-based image containing an emitted assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`rawAssembly` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`rawAssembly` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`rawAssembly` cannot be loaded.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly ReflectionOnlyLoad(byte[] rawAssembly);

  /// <summary>Loads an assembly into the reflection-only context, given its display name.</summary>
  /// <param name="assemblyString">The display name of the assembly, as returned by the `System.Reflection.AssemblyName.FullName` property.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyString` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`assemblyString` is an empty string ("").</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyString` is not found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`assemblyString` is found, but cannot be loaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyString` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly ReflectionOnlyLoad(string assemblyString);

  /// <summary>Loads an assembly into the reflection-only context, given its path.</summary>
  /// <param name="assemblyFile">The path of the file that contains the manifest of the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found, or the module you are trying to load does not specify a file name extension.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`assemblyFile` is found, but could not be loaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.Security.SecurityException">A codebase that does not start with "file://" was specified without the required `System.Net.WebPermission`.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The assembly name exceeds the system-defined maximum length.</exception>
  /// <exception cref="T:System.ArgumentException">`assemblyFile` is an empty string ("").</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly ReflectionOnlyLoadFrom(string assemblyFile);

  /// <summary>Sets the application's entry assembly to the provided assembly object.</summary>
  /// <param name="assembly">Assembly object that represents the application's new entry assembly.</param>
  public static void SetEntryAssembly(Assembly assembly);

  /// <summary>Returns the full name of the assembly, also known as the display name.</summary>
  /// <returns>The full name of the assembly, or the class name if the full name of the assembly cannot be determined.</returns>
  public string ToString();

  /// <summary>Loads an assembly into the load-from context, bypassing some security checks.</summary>
  /// <param name="assemblyFile">The name or path of the file that contains the manifest of the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found, or the module you are trying to load does not specify a filename extension.</exception>
  /// <exception cref="T:System.IO.FileLoadException">A file that was found could not be loaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.Security.SecurityException">A codebase that does not start with "file://" was specified without the required `System.Net.WebPermission`.</exception>
  /// <exception cref="T:System.ArgumentException">The `assemblyFile` parameter is an empty string ("").</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The assembly name exceeds the system-defined maximum length.</exception>
  /// <returns>The loaded assembly.</returns>
  public static Assembly UnsafeLoadFrom(string assemblyFile);
}
