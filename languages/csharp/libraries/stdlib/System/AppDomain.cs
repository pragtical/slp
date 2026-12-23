using System;

/// <summary>Represents an application domain, which is an isolated environment where applications execute. This class cannot be inherited.</summary>
public class AppDomain : MarshalByRefObject {

  /// <summary>Gets the base directory that the assembly resolver uses to probe for assemblies.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <returns>The base directory that the assembly resolver uses to probe for assemblies.</returns>
  public string BaseDirectory { get; }

  /// <summary>Gets the current application domain for the current `System.Threading.Thread`.</summary>
  /// <returns>The current application domain.</returns>
  public static AppDomain CurrentDomain { get; }

  /// <summary>Gets the directory that the assembly resolver uses to probe for dynamically created assemblies.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <returns>The directory that the assembly resolver uses to probe for dynamically created assemblies.</returns>
  public string DynamicDirectory { get; }

  /// <summary>Gets the friendly name of this application domain.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <returns>The friendly name of this application domain.</returns>
  public string FriendlyName { get; }

  /// <summary>Gets an integer that uniquely identifies the application domain within the process.</summary>
  /// <returns>An integer that identifies the application domain.</returns>
  public int Id { get; }

  /// <summary>Gets a value that indicates whether assemblies that are loaded into the current application domain execute with full trust.</summary>
  /// <returns>.NET Framework only: `true` if assemblies that are loaded into the current application domain execute with full trust; otherwise, `false`. .NET Core and .NET 5+: `true` in all cases.</returns>
  public bool IsFullyTrusted { get; }

  /// <summary>Gets a value that indicates whether the current application domain has a set of permissions that is granted to all assemblies that are loaded into the application domain.</summary>
  /// <returns>`true` if the current application domain has a homogenous set of permissions; otherwise, `false`.</returns>
  public bool IsHomogenous { get; }

  /// <summary>Gets or sets a value that indicates whether CPU and memory monitoring of application domains is enabled for the current process. Once monitoring is enabled for a process, it cannot be disabled.</summary>
  /// <exception cref="T:System.ArgumentException">The current process attempted to assign the value `false` to this property.</exception>
  /// <returns>`true` if monitoring is enabled; otherwise `false`.</returns>
  public static bool MonitoringIsEnabled { get; set; }

  /// <summary>Gets the number of bytes that survived the last collection and that are known to be referenced by the current application domain.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `static` (`Shared` in Visual Basic) `System.AppDomain.MonitoringIsEnabled` property is set to `false`.</exception>
  /// <returns>The number of surviving bytes.</returns>
  public long MonitoringSurvivedMemorySize { get; }

  /// <summary>Gets the total bytes that survived from the last collection for all application domains in the process.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `static` (`Shared` in Visual Basic) `System.AppDomain.MonitoringIsEnabled` property is set to `false`.</exception>
  /// <returns>The total number of surviving bytes for the process.</returns>
  public static long MonitoringSurvivedProcessMemorySize { get; }

  /// <summary>Gets the total size, in bytes, of all memory allocations that have been made by the application domain since it was created, without subtracting memory that has been collected.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `static` (`Shared` in Visual Basic) `System.AppDomain.MonitoringIsEnabled` property is set to `false`.</exception>
  /// <returns>The total size of all memory allocations.</returns>
  public long MonitoringTotalAllocatedMemorySize { get; }

  /// <summary>Gets the total processor time that has been used by all threads while executing in the current application domain, since the process started.</summary>
  /// <exception cref="T:System.InvalidOperationException">The `static` (`Shared` in Visual Basic) `System.AppDomain.MonitoringIsEnabled` property is set to `false`.</exception>
  /// <returns>Total processor time for the current application domain.</returns>
  public TimeSpan MonitoringTotalProcessorTime { get; }

  /// <summary>Gets the permission set of a sandboxed application domain.</summary>
  /// <returns>The permission set of the sandboxed application domain.</returns>
  public PermissionSet PermissionSet { get; }

  /// <summary>Gets the path under the base directory where the assembly resolver should probe for private assemblies.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <returns>The path under the base directory where the assembly resolver should probe for private assemblies.</returns>
  public string RelativeSearchPath { get; }

  /// <summary>Gets the application domain configuration information for this instance.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <returns>The application domain initialization information.</returns>
  public AppDomainSetup SetupInformation { get; }

  /// <summary>Gets an indication whether the application domain is configured to shadow copy files.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <returns>`true` if the application domain is configured to shadow copy files; otherwise, `false`.</returns>
  public bool ShadowCopyFiles { get; }

  /// <summary>Occurs when an assembly is loaded.</summary>
  public event AssemblyLoadEventHandler AssemblyLoad;

  /// <summary>Occurs when the resolution of an assembly fails.</summary>
  public event ResolveEventHandler AssemblyResolve;

  /// <summary>Occurs when an `System.AppDomain` is about to be unloaded.</summary>
  public event EventHandler DomainUnload;

  /// <summary>Occurs when an exception is thrown in managed code, before the runtime searches the call stack for an exception handler in the application domain.</summary>
  public event EventHandler<FirstChanceExceptionEventArgs> FirstChanceException;

  /// <summary>Occurs when the default application domain's parent process exits.</summary>
  public event EventHandler ProcessExit;

  /// <summary>Occurs when the resolution of an assembly fails in the reflection-only context.</summary>
  public event ResolveEventHandler ReflectionOnlyAssemblyResolve;

  /// <summary>Occurs when the resolution of a resource fails because the resource is not a valid linked or embedded resource in the assembly.</summary>
  public event ResolveEventHandler ResourceResolve;

  /// <summary>Occurs when the resolution of a type fails.</summary>
  public event ResolveEventHandler TypeResolve;

  /// <summary>Occurs when an exception is not caught.</summary>
  public event UnhandledExceptionEventHandler UnhandledException;

  /// <summary>Appends the specified directory name to the private path list.</summary>
  /// <param name="path">The name of the directory to be appended to the private path.</param>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void AppendPrivatePath(string path);

  /// <summary>Returns the assembly display name after policy has been applied.</summary>
  /// <param name="assemblyName">The assembly display name, in the form provided by the `System.Reflection.Assembly.FullName` property.</param>
  /// <returns>A string containing the assembly display name after policy has been applied.</returns>
  public string ApplyPolicy(string assemblyName);

  /// <summary>Resets the path that specifies the location of private assemblies to the empty string ("").</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void ClearPrivatePath();

  /// <summary>Resets the list of directories containing shadow copied assemblies to the empty string ("").</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void ClearShadowCopyPath();

  /// <summary>Creates a new application domain with the specified name.</summary>
  /// <param name="friendlyName">The friendly name of the domain.</param>
  /// <exception cref="T:System.ArgumentNullException">`friendlyName` is `null`.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: In all cases.</exception>
  /// <returns>The newly created application domain.</returns>
  public static AppDomain CreateDomain(string friendlyName);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly.</summary>
  /// <param name="assemblyName">The display name of the assembly. See `System.Reflection.Assembly.FullName`.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` or `typeName` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.NullReferenceException">This instance is `null`.</exception>
  /// <returns>An object that is a wrapper for the new instance specified by `typeName`. The return value needs to be unwrapped to access the real object.</returns>
  public ObjectHandle CreateInstance(string assemblyName, string typeName);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly. Parameters specify a binder, binding flags, constructor arguments, culture-specific information used to interpret arguments, and optional activation attributes.</summary>
  /// <param name="assemblyName">The display name of the assembly. See `System.Reflection.Assembly.FullName`.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <param name="ignoreCase">A Boolean value specifying whether to perform a case-sensitive search or not.</param>
  /// <param name="bindingAttr">A combination of zero or more bit flags that affect the search for the `typeName` constructor. If `bindingAttr` is zero, a case-sensitive search for public constructors is conducted.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `System.Reflection.MemberInfo` objects using reflection. If `binder` is null, the default binder is used.</param>
  /// <param name="args">The arguments to pass to the constructor. This array of arguments must match in number, order, and type the parameters of the constructor to invoke. If the parameterless constructor is preferred, `args` must be an empty array or null.</param>
  /// <param name="culture">Culture-specific information that governs the coercion of `args` to the formal types declared for the `typeName` constructor. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. Typically, an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` or `typeName` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching constructor was found.</exception>
  /// <exception cref="T:System.NotSupportedException">The caller cannot provide activation attributes for an object that does not inherit from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.NullReferenceException">This instance is `null`.</exception>
  /// <returns>An object that is a wrapper for the new instance specified by `typeName`. The return value needs to be unwrapped to access the real object.</returns>
  public ObjectHandle CreateInstance(string assemblyName, string typeName, bool ignoreCase, BindingFlags bindingAttr, Binder binder, object[] args, CultureInfo culture, object[] activationAttributes);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly. A parameter specifies an array of activation attributes.</summary>
  /// <param name="assemblyName">The display name of the assembly. See `System.Reflection.Assembly.FullName`.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. Typically, an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects.Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` or `typeName` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.NotSupportedException">The caller cannot provide activation attributes for an object that does not inherit from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.NullReferenceException">This instance is `null`.</exception>
  /// <returns>An object that is a wrapper for the new instance specified by `typeName`. The return value needs to be unwrapped to access the real object.</returns>
  public ObjectHandle CreateInstance(string assemblyName, string typeName, object[] activationAttributes);

  /// <summary>Creates a new instance of the specified type. Parameters specify the assembly where the type is defined, and the name of the type.</summary>
  /// <param name="assemblyName">The display name of the assembly. See `System.Reflection.Assembly.FullName`.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` or `typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>An instance of the object specified by `typeName`.</returns>
  public object CreateInstanceAndUnwrap(string assemblyName, string typeName);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly, specifying whether the case of the type name is ignored; the binding attributes and the binder that are used to select the type to be created; the arguments of the constructor; the culture; and the activation attributes.</summary>
  /// <param name="assemblyName">The display name of the assembly. See `System.Reflection.Assembly.FullName`.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <param name="ignoreCase">A Boolean value specifying whether to perform a case-sensitive search or not.</param>
  /// <param name="bindingAttr">A combination of zero or more bit flags that affect the search for the `typeName` constructor. If `bindingAttr` is zero, a case-sensitive search for public constructors is conducted.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `System.Reflection.MemberInfo` objects using reflection. If `binder` is null, the default binder is used.</param>
  /// <param name="args">The arguments to pass to the constructor. This array of arguments must match in number, order, and type the parameters of the constructor to invoke. If the parameterless constructor is preferred, `args` must be an empty array or null.</param>
  /// <param name="culture">A culture-specific object used to govern the coercion of types. If `culture` is `null`, the `CultureInfo` for the current thread is used.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. Typically, an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object. that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` or `typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.NotSupportedException">The caller cannot provide activation attributes for an object that does not inherit from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>An instance of the object specified by `typeName`.</returns>
  public object CreateInstanceAndUnwrap(string assemblyName, string typeName, bool ignoreCase, BindingFlags bindingAttr, Binder binder, object[] args, CultureInfo culture, object[] activationAttributes);

  /// <summary>Creates a new instance of the specified type. Parameters specify the assembly where the type is defined, the name of the type, and an array of activation attributes.</summary>
  /// <param name="assemblyName">The display name of the assembly. See `System.Reflection.Assembly.FullName`.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. Typically, an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects.Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` or `typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.NotSupportedException">The caller cannot provide activation attributes for an object that does not inherit from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>An instance of the object specified by `typeName`.</returns>
  public object CreateInstanceAndUnwrap(string assemblyName, string typeName, object[] activationAttributes);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly file.</summary>
  /// <param name="assemblyFile">The name, including the path, of a file that contains an assembly that defines the requested type. The assembly is loaded using the `System.Reflection.Assembly.LoadFrom(System.String)` method.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`. -or- `typeName` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` was not found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyFile`.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.MissingMethodException">No parameterless public constructor was found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have sufficient permission to call this constructor.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <exception cref="T:System.NullReferenceException">This instance is `null`.</exception>
  /// <returns>An object that is a wrapper for the new instance, or `null` if `typeName` is not found. The return value needs to be unwrapped to access the real object.</returns>
  public ObjectHandle CreateInstanceFrom(string assemblyFile, string typeName);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly file.</summary>
  /// <param name="assemblyFile">The name, including the path, of a file that contains an assembly that defines the requested type. The assembly is loaded using the `System.Reflection.Assembly.LoadFrom(System.String)` method.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <param name="ignoreCase">A Boolean value specifying whether to perform a case-sensitive search or not.</param>
  /// <param name="bindingAttr">A combination of zero or more bit flags that affect the search for the `typeName` constructor. If `bindingAttr` is zero, a case-sensitive search for public constructors is conducted.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `System.Reflection.MemberInfo` objects through reflection. If `binder` is null, the default binder is used.</param>
  /// <param name="args">The arguments to pass to the constructor. This array of arguments must match in number, order, and type the parameters of the constructor to invoke. If the parameterless constructor is preferred, `args` must be an empty array or null.</param>
  /// <param name="culture">Culture-specific information that governs the coercion of `args` to the formal types declared for the `typeName` constructor. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. Typically, an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`. -or- `typeName` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The caller cannot provide activation attributes for an object that does not inherit from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` was not found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyFile`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have sufficient permission to call this constructor.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <exception cref="T:System.NullReferenceException">This instance is `null`.</exception>
  /// <returns>An object that is a wrapper for the new instance, or `null` if `typeName` is not found. The return value needs to be unwrapped to access the real object.</returns>
  public ObjectHandle CreateInstanceFrom(string assemblyFile, string typeName, bool ignoreCase, BindingFlags bindingAttr, Binder binder, object[] args, CultureInfo culture, object[] activationAttributes);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly file.</summary>
  /// <param name="assemblyFile">The name, including the path, of a file that contains an assembly that defines the requested type. The assembly is loaded using the `System.Reflection.Assembly.LoadFrom(System.String)` method.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. Typically, an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects.Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` was not found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyFile`.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have sufficient permission to call this constructor.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.NotSupportedException">The caller cannot provide activation attributes for an object that does not inherit from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <exception cref="T:System.NullReferenceException">This instance is `null`.</exception>
  /// <returns>An object that is a wrapper for the new instance, or `null` if `typeName` is not found. The return value needs to be unwrapped to access the real object.</returns>
  public ObjectHandle CreateInstanceFrom(string assemblyFile, string typeName, object[] activationAttributes);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly file.</summary>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` is `null`. -or- `typeName` is `null`.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.MissingMethodException">No parameterless public constructor was found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have sufficient permission to call this constructor.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>The requested object, or `null` if `typeName` is not found.</returns>
  public object CreateInstanceFromAndUnwrap(string assemblyFile, string typeName);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly file, specifying whether the case of the type name is ignored; the binding attributes and the binder that are used to select the type to be created; the arguments of the constructor; the culture; and the activation attributes.</summary>
  /// <param name="assemblyFile">The file name and path of the assembly that defines the requested type.</param>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly, as returned by the `System.Type.FullName` property.</param>
  /// <param name="ignoreCase">A Boolean value specifying whether to perform a case-sensitive search or not.</param>
  /// <param name="bindingAttr">A combination of zero or more bit flags that affect the search for the `typeName` constructor. If `bindingAttr` is zero, a case-sensitive search for public constructors is conducted.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `System.Reflection.MemberInfo` objects through reflection. If `binder` is null, the default binder is used.</param>
  /// <param name="args">The arguments to pass to the constructor. This array of arguments must match in number, order, and type the parameters of the constructor to invoke. If the parameterless constructor is preferred, `args` must be an empty array or null.</param>
  /// <param name="culture">Culture-specific information that governs the coercion of `args` to the formal types declared for the `typeName` constructor. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. Typically, an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`. -or- `typeName` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The caller cannot provide activation attributes for an object that does not inherit from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` was not found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyFile`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have sufficient permission to call this constructor.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly. -or- `assemblyFile` was compiled with a later version of the common language runtime that the version that is currently loaded.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>The requested object, or `null` if `typeName` is not found.</returns>
  public object CreateInstanceFromAndUnwrap(string assemblyFile, string typeName, bool ignoreCase, BindingFlags bindingAttr, Binder binder, object[] args, CultureInfo culture, object[] activationAttributes);

  /// <summary>Creates a new instance of the specified type defined in the specified assembly file.</summary>
  /// <param name="typeName">The fully qualified name of the requested type, including the namespace but not the assembly (see the `System.Type.FullName` property).</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. Typically, an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects.Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` is `null`. -or- `typeName` is `null`.</exception>
  /// <exception cref="T:System.NotSupportedException">The caller cannot provide activation attributes for an object that does not inherit from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.MissingMethodException">No parameterless public constructor was found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have sufficient permission to call this constructor.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>The requested object, or `null` if `typeName` is not found.</returns>
  public object CreateInstanceFromAndUnwrap(string assemblyFile, string typeName, object[] activationAttributes);

  /// <summary>Executes the assembly contained in the specified file.</summary>
  /// <param name="assemblyFile">The name of the file that contains the assembly to execute.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <exception cref="T:System.MissingMethodException">The specified assembly has no entry point.</exception>
  /// <returns>The value returned by the entry point of the assembly.</returns>
  public int ExecuteAssembly(string assemblyFile);

  /// <summary>Executes the assembly contained in the specified file, using the specified arguments.</summary>
  /// <param name="assemblyFile">The name of the file that contains the assembly to execute.</param>
  /// <param name="args">The arguments to the entry point of the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <exception cref="T:System.MissingMethodException">The specified assembly has no entry point.</exception>
  /// <returns>The value that is returned by the entry point of the assembly.</returns>
  public int ExecuteAssembly(string assemblyFile, string[] args);

  /// <summary>Executes the assembly contained in the specified file, using the specified arguments, hash value, and hash algorithm.</summary>
  /// <param name="assemblyFile">The name of the file that contains the assembly to execute.</param>
  /// <param name="args">The arguments to the entry point of the assembly.</param>
  /// <param name="hashValue">Represents the value of the computed hash code.</param>
  /// <param name="hashAlgorithm">Represents the hash algorithm used by the assembly manifest.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyFile` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` is not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <exception cref="T:System.MissingMethodException">The specified assembly has no entry point.</exception>
  /// <returns>The value that is returned by the entry point of the assembly.</returns>
  public int ExecuteAssembly(string assemblyFile, string[] args, byte[] hashValue, AssemblyHashAlgorithm hashAlgorithm);

  /// <summary>Executes the assembly given an `System.Reflection.AssemblyName`, using the specified arguments.</summary>
  /// <param name="assemblyName">An `System.Reflection.AssemblyName` object representing the name of the assembly.</param>
  /// <param name="args">Command-line arguments to pass when starting the process.</param>
  /// <exception cref="T:System.IO.FileNotFoundException">The assembly specified by `assemblyName` is not found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly specified by `assemblyName` was found, but could not be loaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly specified by `assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.MissingMethodException">The specified assembly has no entry point.</exception>
  /// <returns>The value that is returned by the entry point of the assembly.</returns>
  public int ExecuteAssemblyByName(AssemblyName assemblyName, params string[] args);

  /// <summary>Executes an assembly given its display name.</summary>
  /// <param name="assemblyName">The display name of the assembly. See `System.Reflection.Assembly.FullName`.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The assembly specified by `assemblyName` is not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly specified by `assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly specified by `assemblyName` was found, but could not be loaded.</exception>
  /// <exception cref="T:System.MissingMethodException">The specified assembly has no entry point.</exception>
  /// <returns>The value returned by the entry point of the assembly.</returns>
  public int ExecuteAssemblyByName(string assemblyName);

  /// <summary>Executes the assembly given its display name, using the specified arguments.</summary>
  /// <param name="assemblyName">The display name of the assembly. See `System.Reflection.Assembly.FullName`.</param>
  /// <param name="args">Command-line arguments to pass when starting the process.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyName` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The assembly specified by `assemblyName` is not found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">The assembly specified by `assemblyName` was found, but could not be loaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">The assembly specified by `assemblyName` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.MissingMethodException">The specified assembly has no entry point.</exception>
  /// <returns>The value that is returned by the entry point of the assembly.</returns>
  public int ExecuteAssemblyByName(string assemblyName, params string[] args);

  /// <summary>Gets the assemblies that have been loaded into the execution context of this application domain.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <returns>An array of assemblies in this application domain.</returns>
  public Assembly[] GetAssemblies();

  /// <summary>Gets the current thread identifier.</summary>
  /// <returns>A 32-bit signed integer that is the identifier of the current thread.</returns>
  public static int GetCurrentThreadId();

  /// <summary>Gets the value stored in the current application domain for the specified name.</summary>
  /// <param name="name">The name of a predefined application domain property, or the name of an application domain property you have defined.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <returns>The value of the `name` property, or `null` if the property does not exist.</returns>
  public object GetData(string name);

  /// <summary>Gets a nullable Boolean value that indicates whether any compatibility switches are set, and if so, whether the specified compatibility switch is set.</summary>
  /// <param name="value">The compatibility switch to test.</param>
  /// <returns>A null reference (`Nothing` in Visual Basic) if no compatibility switches are set; otherwise, a Boolean value that indicates whether the compatibility switch that is specified by `value` is set.</returns>
  public Nullable<bool> IsCompatibilitySwitchSet(string value);

  /// <summary>Returns a value that indicates whether the application domain is the default application domain for the process.</summary>
  /// <returns>`true` if the current `System.AppDomain` object represents the default application domain for the process; otherwise, `false`.</returns>
  public bool IsDefaultAppDomain();

  /// <summary>Indicates whether this application domain is unloading, and the objects it contains are being finalized by the common language runtime.</summary>
  /// <returns>`true` if this application domain is unloading and the common language runtime has started invoking finalizers; otherwise, `false`.</returns>
  public bool IsFinalizingForUnload();

  /// <summary>Loads the `System.Reflection.Assembly` with a common object file format (COFF) based image containing an emitted `System.Reflection.Assembly`.</summary>
  /// <param name="rawAssembly">An array of type `byte` that is a COFF-based image containing an emitted assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`rawAssembly` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`rawAssembly` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>The loaded assembly.</returns>
  public Assembly Load(byte[] rawAssembly);

  /// <summary>Loads the `System.Reflection.Assembly` with a common object file format (COFF) based image containing an emitted `System.Reflection.Assembly`. The raw bytes representing the symbols for the `System.Reflection.Assembly` are also loaded.</summary>
  /// <param name="rawAssembly">An array of type `byte` that is a COFF-based image containing an emitted assembly.</param>
  /// <param name="rawSymbolStore">An array of type `byte` containing the raw bytes representing the symbols for the assembly.</param>
  /// <exception cref="T:System.ArgumentNullException">`rawAssembly` is `null`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`rawAssembly` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>The loaded assembly.</returns>
  public Assembly Load(byte[] rawAssembly, byte[] rawSymbolStore);

  /// <summary>Loads an `System.Reflection.Assembly` given its `System.Reflection.AssemblyName`.</summary>
  /// <param name="assemblyRef">An object that describes the assembly to load.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyRef` is `null`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyRef` is not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyRef` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>The loaded assembly.</returns>
  public Assembly Load(AssemblyName assemblyRef);

  /// <summary>Loads an `System.Reflection.Assembly` given its display name.</summary>
  /// <param name="assemblyString">The display name of the assembly. See `System.Reflection.Assembly.FullName`.</param>
  /// <exception cref="T:System.ArgumentNullException">`assemblyString` is `null`</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyString` is not found.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyString` is not a valid assembly for the currently loaded runtime.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences.</exception>
  /// <returns>The loaded assembly.</returns>
  public Assembly Load(string assemblyString);

  /// <summary>Returns the assemblies that have been loaded into the reflection-only context of the application domain.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">An operation is attempted on an unloaded application domain.</exception>
  /// <returns>An array of `System.Reflection.Assembly` objects that represent the assemblies loaded into the reflection-only context of the application domain.</returns>
  public Assembly[] ReflectionOnlyGetAssemblies();

  /// <summary>Establishes the specified directory path as the location where assemblies are shadow copied.</summary>
  /// <param name="path">The fully qualified path to the shadow copy location.</param>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void SetCachePath(string path);

  /// <summary>Assigns the specified value to the specified application domain property.</summary>
  /// <param name="name">The name of a user-defined application domain property to create or change.</param>
  /// <param name="data">The value of the property.</param>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void SetData(string name, object data);

  /// <summary>Establishes the specified directory path as the base directory for subdirectories where dynamically generated files are stored and accessed.</summary>
  /// <param name="path">The fully qualified path that is the base directory for subdirectories where dynamic assemblies are stored.</param>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void SetDynamicBase(string path);

  /// <summary>Specifies how principal and identity objects should be attached to a thread if the thread attempts to bind to a principal while executing in this application domain.</summary>
  /// <param name="policy">One of the `System.Security.Principal.PrincipalPolicy` values that specifies the type of the principal object to attach to threads.</param>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void SetPrincipalPolicy(PrincipalPolicy policy);

  /// <summary>Turns on shadow copying.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void SetShadowCopyFiles();

  /// <summary>Establishes the specified directory path as the location of assemblies to be shadow copied.</summary>
  /// <param name="path">A list of directory names, where each name is separated by a semicolon.</param>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void SetShadowCopyPath(string path);

  /// <summary>Sets the default principal object to be attached to threads if they attempt to bind to a principal while executing in this application domain.</summary>
  /// <param name="principal">The principal object to attach to threads.</param>
  /// <exception cref="T:System.ArgumentNullException">`principal` is `null`.</exception>
  /// <exception cref="T:System.Security.Policy.PolicyException">The thread principal has already been set.</exception>
  /// <exception cref="T:System.AppDomainUnloadedException">The operation is attempted on an unloaded application domain.</exception>
  public void SetThreadPrincipal(IPrincipal principal);

  /// <summary>Obtains a string representation that includes the friendly name of the application domain and any context policies.</summary>
  /// <exception cref="T:System.AppDomainUnloadedException">The application domain represented by the current `System.AppDomain` has been unloaded.</exception>
  /// <returns>A string formed by concatenating the literal string "Name:", the friendly name of the application domain, and either string representations of the context policies or the string "There are no context policies."</returns>
  public string ToString();

  /// <summary>Unloads the specified application domain.</summary>
  /// <param name="domain">An application domain to unload.</param>
  /// <exception cref="T:System.ArgumentNullException">`domain` is `null`.</exception>
  /// <exception cref="T:System.CannotUnloadAppDomainException">.NET Core and .NET 5+ only: In all cases. -or- `domain` could not be unloaded.</exception>
  /// <exception cref="T:System.Exception">An error occurred during the unload process.</exception>
  public static void Unload(AppDomain domain);
}
