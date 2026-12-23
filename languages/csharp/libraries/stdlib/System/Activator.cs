using System;

/// <summary>Contains methods to create types of objects locally or remotely, or obtain references to existing remote objects. This class cannot be inherited.</summary>
public class Activator {

  /// <summary>Creates an instance of the type whose name is specified, using the named assembly and parameterless constructor.</summary>
  /// <param name="assemblyName">The name of the assembly where the type named `typeName` is sought. If `assemblyName` is `null`, the executing assembly is searched.</param>
  /// <param name="typeName">The fully qualified name of the type to create an instance of.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">You cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor, which was invoked through reflection, threw an exception.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidComObjectException">The COM type was not obtained through `erload:System.Type.GetTypeFromProgID` or `erload:System.Type.GetTypeFromCLSID`.</exception>
  /// <exception cref="T:System.NotSupportedException">Creation of `System.TypedReference`, `System.ArgIterator`, `System.Void`, and `System.RuntimeArgumentHandle` types, or arrays of those types, is not supported.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly. -or- The common language runtime (CLR) version 2.0 or later is currently loaded, and `assemblyName` was compiled for a version of the CLR that is later than the currently loaded version. Note that the .NET Framework versions 2.0, 3.0, and 3.5 all use CLR version 2.0.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences. -or- The assembly name or code base is invalid.</exception>
  /// <returns>A handle that must be unwrapped to access the newly created object, or `null` for `System.Nullable` instances.</returns>
  public static ObjectHandle CreateInstance(string assemblyName, string typeName);

  /// <summary>Creates an instance of the type whose name is specified, using the named assembly and the constructor that best matches the specified parameters.</summary>
  /// <param name="assemblyName">The name of the assembly where the type named `typeName` is sought. If `assemblyName` is `null`, the executing assembly is searched.</param>
  /// <param name="typeName">The fully qualified name of the type to create an instance of.</param>
  /// <param name="ignoreCase">`true` to specify that the search for `typeName` is not case-sensitive; `false` to specify that the search is case-sensitive.</param>
  /// <param name="bindingAttr">A combination of zero or more bit flags that affect the search for the `typeName` constructor. If `bindingAttr` is zero, a case-sensitive search for public constructors is conducted.</param>
  /// <param name="binder">An object that uses `bindingAttr` and `args` to seek and identify the `typeName` constructor. If `binder` is `null`, the default binder is used.</param>
  /// <param name="args">An array of arguments that match in number, order, and type the parameters of the constructor to invoke. If `args` is an empty array or `null`, the constructor that takes no parameters (the parameterless constructor) is invoked.</param>
  /// <param name="culture">Culture-specific information that governs the coercion of `args` to the formal types declared for the `typeName` constructor. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. This is typically an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor, which was invoked through reflection, threw an exception.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidComObjectException">The COM type was not obtained through `erload:System.Type.GetTypeFromProgID` or `erload:System.Type.GetTypeFromCLSID`.</exception>
  /// <exception cref="T:System.NotSupportedException">Creation of `System.TypedReference`, `System.ArgIterator`, `System.Void`, and `System.RuntimeArgumentHandle` types, or arrays of those types, is not supported. -or- `activationAttributes` is not an empty array, and the type being created does not derive from `System.MarshalByRefObject`. -or- The constructor that best matches `args` has `varargs` arguments.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly. -or- The common language runtime (CLR) version 2.0 or later is currently loaded, and `assemblyName` was compiled for a version of the CLR that is later than the currently loaded version. Note that the .NET Framework versions 2.0, 3.0, and 3.5 all use CLR version 2.0.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences. -or- The assembly name or code base is invalid.</exception>
  /// <returns>A handle that must be unwrapped to access the newly created instance, or `null` for `System.Nullable` instances with no value.</returns>
  public static ObjectHandle CreateInstance(string assemblyName, string typeName, bool ignoreCase, BindingFlags bindingAttr, Binder binder, object[] args, CultureInfo culture, object[] activationAttributes);

  /// <summary>Creates an instance of the type whose name is specified, using the named assembly and parameterless constructor.</summary>
  /// <param name="assemblyName">The name of the assembly where the type named `typeName` is sought. If `assemblyName` is `null`, the executing assembly is searched.</param>
  /// <param name="typeName">The fully qualified name of the type to create an instance of.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. This is typically an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyName`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyName` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidComObjectException">The COM type was not obtained through `erload:System.Type.GetTypeFromProgID` or `erload:System.Type.GetTypeFromCLSID`.</exception>
  /// <exception cref="T:System.NotSupportedException">Creation of `System.TypedReference`, `System.ArgIterator`, `System.Void`, and `System.RuntimeArgumentHandle` types, or arrays of those types, is not supported. -or- `activationAttributes` is not an empty array, and the type being created does not derive from `System.MarshalByRefObject`. -or- `activationAttributes` is not a `System.Runtime.Remoting.Activation.UrlAttribute` array.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyName` is not a valid assembly. -or- The common language runtime (CLR) version 2.0 or later is currently loaded, and `assemblyName` was compiled for a version of the CLR that is later than the currently loaded version. Note that the .NET Framework versions 2.0, 3.0, and 3.5 all use CLR version 2.0.</exception>
  /// <exception cref="T:System.IO.FileLoadException">An assembly or module was loaded twice with two different evidences. -or- The assembly name or code base is invalid.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The invoked constructor throws an exception. -or- An error occurred when attempting remote activation in a target specified in `activationAttributes`.</exception>
  /// <returns>A handle that must be unwrapped to access the newly created object, or `null` for `System.Nullable` instances.</returns>
  public static ObjectHandle CreateInstance(string assemblyName, string typeName, object[] activationAttributes);

  /// <summary>Creates an instance of the specified type using that type's parameterless constructor.</summary>
  /// <param name="type">The type of object to create.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not a `RuntimeType`. -or- `type` is an open generic type (that is, the `System.Type.ContainsGenericParameters` property returns `true`).</exception>
  /// <exception cref="T:System.NotSupportedException">`type` cannot be a `System.Reflection.Emit.TypeBuilder`. -or- Creation of `System.TypedReference`, `System.ArgIterator`, `System.Void`, and `System.RuntimeArgumentHandle` types, or arrays of those types, is not supported. -or- The assembly that contains `type` is a dynamic assembly that was created with `System.Reflection.Emit.AssemblyBuilderAccess.Save`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor being called throws an exception.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidComObjectException">The COM type was not obtained through `erload:System.Type.GetTypeFromProgID` or `erload:System.Type.GetTypeFromCLSID`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MissingMemberException`, instead.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">`type` is a COM object but the class identifier used to obtain the type is invalid, or the identified class is not registered.</exception>
  /// <exception cref="T:System.TypeLoadException">`type` is not a valid type.</exception>
  /// <returns>A reference to the newly created object, or `null` for `System.Nullable` instances.</returns>
  public static object CreateInstance(Type type);

  /// <summary>Creates an instance of the specified type using that type's parameterless constructor.</summary>
  /// <param name="type">The type of object to create.</param>
  /// <param name="nonPublic">`true` if a public or nonpublic parameterless constructor can match; `false` if only a public parameterless constructor can match.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not a `RuntimeType`. -or- `type` is an open generic type (that is, the `System.Type.ContainsGenericParameters` property returns `true`).</exception>
  /// <exception cref="T:System.NotSupportedException">`type` cannot be a `System.Reflection.Emit.TypeBuilder`. -or- Creation of `System.TypedReference`, `System.ArgIterator`, `System.Void`, and `System.RuntimeArgumentHandle` types, or arrays of those types, is not supported. -or- The assembly that contains `type` is a dynamic assembly that was created with `System.Reflection.Emit.AssemblyBuilderAccess.Save`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor being called throws an exception.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidComObjectException">The COM type was not obtained through `erload:System.Type.GetTypeFromProgID` or `erload:System.Type.GetTypeFromCLSID`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">`type` is a COM object but the class identifier used to obtain the type is invalid, or the identified class is not registered.</exception>
  /// <exception cref="T:System.TypeLoadException">`type` is not a valid type.</exception>
  /// <returns>A reference to the newly created object, or `null` for `System.Nullable` instances.</returns>
  public static object CreateInstance(Type type, bool nonPublic);

  /// <summary>Creates an instance of the specified type using the constructor that best matches the specified parameters.</summary>
  /// <param name="type">The type of object to create.</param>
  /// <param name="args">An array of arguments that match in number, order, and type the parameters of the constructor to invoke. If `args` is an empty array or `null`, the constructor that takes no parameters (the parameterless constructor) is invoked.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not a `RuntimeType`. -or- `type` is an open generic type (that is, the `System.Type.ContainsGenericParameters` property returns `true`).</exception>
  /// <exception cref="T:System.NotSupportedException">`type` cannot be a `System.Reflection.Emit.TypeBuilder`. -or- Creation of `System.TypedReference`, `System.ArgIterator`, `System.Void`, and `System.RuntimeArgumentHandle` types, or arrays of those types, is not supported. -or- The assembly that contains `type` is a dynamic assembly that was created with `System.Reflection.Emit.AssemblyBuilderAccess.Save`. -or- The constructor that best matches `args` has `varargs` arguments.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor being called throws an exception.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidComObjectException">The COM type was not obtained through `erload:System.Type.GetTypeFromProgID` or `erload:System.Type.GetTypeFromCLSID`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MissingMemberException`, instead.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">`type` is a COM object but the class identifier used to obtain the type is invalid, or the identified class is not registered.</exception>
  /// <exception cref="T:System.TypeLoadException">`type` is not a valid type.</exception>
  /// <returns>A reference to the newly created object, or `null` for `System.Nullable` instances with no value.</returns>
  public static object CreateInstance(Type type, params object[] args);

  /// <summary>Creates an instance of the specified type using the constructor that best matches the specified parameters.</summary>
  /// <param name="type">The type of object to create.</param>
  /// <param name="args">An array of arguments that match in number, order, and type the parameters of the constructor to invoke. If `args` is an empty array or `null`, the constructor that takes no parameters (the parameterless constructor) is invoked.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. This is typically an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not a `RuntimeType`. -or- `type` is an open generic type (that is, the `System.Type.ContainsGenericParameters` property returns `true`).</exception>
  /// <exception cref="T:System.NotSupportedException">`type` cannot be a `System.Reflection.Emit.TypeBuilder`. -or- Creation of `System.TypedReference`, `System.ArgIterator`, `System.Void`, and `System.RuntimeArgumentHandle` types, or arrays of those types, is not supported. -or- `activationAttributes` is not an empty array, and the type being created does not derive from `System.MarshalByRefObject`. -or- The assembly that contains `type` is a dynamic assembly that was created with `System.Reflection.Emit.AssemblyBuilderAccess.Save`. -or- The constructor that best matches `args` has `varargs` arguments.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor being called throws an exception.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidComObjectException">The COM type was not obtained through `erload:System.Type.GetTypeFromProgID` or `erload:System.Type.GetTypeFromCLSID`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">`type` is a COM object but the class identifier used to obtain the type is invalid, or the identified class is not registered.</exception>
  /// <exception cref="T:System.TypeLoadException">`type` is not a valid type.</exception>
  /// <returns>A reference to the newly created object, or `null` for `System.Nullable` instances with no value.</returns>
  public static object CreateInstance(Type type, object[] args, object[] activationAttributes);

  /// <summary>Creates an instance of the specified type using the constructor that best matches the specified parameters.</summary>
  /// <param name="type">The type of object to create.</param>
  /// <param name="bindingAttr">A combination of zero or more bit flags that affect the search for the `type` constructor. If `bindingAttr` is zero, a case-sensitive search for public constructors is conducted.</param>
  /// <param name="binder">An object that uses `bindingAttr` and `args` to seek and identify the `type` constructor. If `binder` is `null`, the default binder is used.</param>
  /// <param name="args">An array of arguments that match in number, order, and type the parameters of the constructor to invoke. If `args` is an empty array or `null`, the constructor that takes no parameters (the parameterless constructor) is invoked.</param>
  /// <param name="culture">Culture-specific information that governs the coercion of `args` to the formal types declared for the `type` constructor. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not a `RuntimeType`. -or- `type` is an open generic type (that is, the `System.Type.ContainsGenericParameters` property returns `true`).</exception>
  /// <exception cref="T:System.NotSupportedException">`type` cannot be a `System.Reflection.Emit.TypeBuilder`. -or- Creation of `System.TypedReference`, `System.ArgIterator`, `System.Void`, and `System.RuntimeArgumentHandle` types, or arrays of those types, is not supported. -or- The assembly that contains `type` is a dynamic assembly that was created with `System.Reflection.Emit.AssemblyBuilderAccess.Save`. -or- The constructor that best matches `args` has `varargs` arguments.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor being called throws an exception.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidComObjectException">The COM type was not obtained through `erload:System.Type.GetTypeFromProgID` or `erload:System.Type.GetTypeFromCLSID`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching constructor was found.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">`type` is a COM object but the class identifier used to obtain the type is invalid, or the identified class is not registered.</exception>
  /// <exception cref="T:System.TypeLoadException">`type` is not a valid type.</exception>
  /// <returns>A reference to the newly created object, or `null` for `System.Nullable` instances with no value.</returns>
  public static object CreateInstance(Type type, BindingFlags bindingAttr, Binder binder, object[] args, CultureInfo culture);

  /// <summary>Creates an instance of the specified type using the constructor that best matches the specified parameters.</summary>
  /// <param name="type">The type of object to create.</param>
  /// <param name="bindingAttr">A combination of zero or more bit flags that affect the search for the `type` constructor. If `bindingAttr` is zero, a case-sensitive search for public constructors is conducted.</param>
  /// <param name="binder">An object that uses `bindingAttr` and `args` to seek and identify the `type` constructor. If `binder` is `null`, the default binder is used.</param>
  /// <param name="args">An array of arguments that match in number, order, and type the parameters of the constructor to invoke. If `args` is an empty array or `null`, the constructor that takes no parameters (the parameterless constructor) is invoked.</param>
  /// <param name="culture">Culture-specific information that governs the coercion of `args` to the formal types declared for the `type` constructor. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. This is typically an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` is not a `RuntimeType`. -or- `type` is an open generic type (that is, the `System.Type.ContainsGenericParameters` property returns `true`).</exception>
  /// <exception cref="T:System.NotSupportedException">`type` cannot be a `System.Reflection.Emit.TypeBuilder`. -or- Creation of `System.TypedReference`, `System.ArgIterator`, `System.Void`, and `System.RuntimeArgumentHandle` types, or arrays of those types, is not supported. -or- `activationAttributes` is not an empty array, and the type being created does not derive from `System.MarshalByRefObject`. -or- The assembly that contains `type` is a dynamic assembly that was created with `System.Reflection.Emit.AssemblyBuilderAccess.Save`. -or- The constructor that best matches `args` has `varargs` arguments.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor being called throws an exception.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.InvalidComObjectException">The COM type was not obtained through `erload:System.Type.GetTypeFromProgID` or `erload:System.Type.GetTypeFromCLSID`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching constructor was found.</exception>
  /// <exception cref="T:System.Runtime.InteropServices.COMException">`type` is a COM object but the class identifier used to obtain the type is invalid, or the identified class is not registered.</exception>
  /// <exception cref="T:System.TypeLoadException">`type` is not a valid type.</exception>
  /// <returns>A reference to the newly created object, or `null` for `System.Nullable` instances with no value.</returns>
  public static object CreateInstance(Type type, BindingFlags bindingAttr, Binder binder, object[] args, CultureInfo culture, object[] activationAttributes);

  /// <summary>Creates an instance of the type whose name is specified, using the named assembly file and parameterless constructor.</summary>
  /// <param name="assemblyFile">The name of a file that contains an assembly where the type named `typeName` is sought.</param>
  /// <param name="typeName">The name of the type to create an instance of.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyFile`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor, which was invoked through reflection, threw an exception.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does have the required `System.Security.Permissions.FileIOPermission`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly. -or- The common language runtime (CLR) version 2.0 or later is currently loaded, and `assemblyFile` was compiled for a version of the CLR that is later than the currently loaded version. Note that the .NET Framework versions 2.0, 3.0, and 3.5 all use CLR version 2.0.</exception>
  /// <returns>A handle that must be unwrapped to access the newly created object, or `null` for `System.Nullable` instances.</returns>
  public static ObjectHandle CreateInstanceFrom(string assemblyFile, string typeName);

  /// <summary>Creates an instance of the type whose name is specified, using the named assembly file and the constructor that best matches the specified parameters.</summary>
  /// <param name="assemblyFile">The name of a file that contains an assembly where the type named `typeName` is sought.</param>
  /// <param name="typeName">The name of the type to create an instance of.</param>
  /// <param name="ignoreCase">`true` to specify that the search for `typeName` is not case-sensitive; `false` to specify that the search is case-sensitive.</param>
  /// <param name="bindingAttr">A combination of zero or more bit flags that affect the search for the `typeName` constructor. If `bindingAttr` is zero, a case-sensitive search for public constructors is conducted.</param>
  /// <param name="binder">An object that uses `bindingAttr` and `args` to seek and identify the `typeName` constructor. If `binder` is `null`, the default binder is used.</param>
  /// <param name="args">An array of arguments that match in number, order, and type the parameters of the constructor to invoke. If `args` is an empty array or `null`, the constructor that takes no parameters (the parameterless constructor) is invoked.</param>
  /// <param name="culture">Culture-specific information that governs the coercion of `args` to the formal types declared for the `typeName` constructor. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. This is typically an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyFile`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor, which was invoked through reflection, threw an exception.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required `System.Security.Permissions.FileIOPermission`.</exception>
  /// <exception cref="T:System.NotSupportedException">`activationAttributes` is not an empty array, and the type being created does not derive from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly. -or- The common language runtime (CLR) version 2.0 or later is currently loaded, and `assemblyFile` was compiled for a version of the CLR that is later than the currently loaded version. Note that the .NET Framework versions 2.0, 3.0, and 3.5 all use CLR version 2.0.</exception>
  /// <returns>A handle that must be unwrapped to access the newly created object, or `null` for `System.Nullable` instances.</returns>
  public static ObjectHandle CreateInstanceFrom(string assemblyFile, string typeName, bool ignoreCase, BindingFlags bindingAttr, Binder binder, object[] args, CultureInfo culture, object[] activationAttributes);

  /// <summary>Creates an instance of the type whose name is specified, using the named assembly file and parameterless constructor.</summary>
  /// <param name="assemblyFile">The name of a file that contains an assembly where the type named `typeName` is sought.</param>
  /// <param name="typeName">The name of the type to create an instance of.</param>
  /// <param name="activationAttributes">An array of one or more attributes that can participate in activation. This is typically an array that contains a single `System.Runtime.Remoting.Activation.UrlAttribute` object that specifies the URL that is required to activate a remote object. This parameter is related to client-activated objects. Client activation is a legacy technology that is retained for backward compatibility but is not recommended for new development. Distributed applications should instead use Windows Communication Foundation.</param>
  /// <exception cref="T:System.ArgumentNullException">`typeName` is `null`.</exception>
  /// <exception cref="T:System.MissingMethodException">No matching public constructor was found.</exception>
  /// <exception cref="T:System.TypeLoadException">`typeName` was not found in `assemblyFile`.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`assemblyFile` was not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have permission to call this constructor.</exception>
  /// <exception cref="T:System.MemberAccessException">Cannot create an instance of an abstract class, or this member was invoked with a late-binding mechanism.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The constructor, which was invoked through reflection, threw an exception.</exception>
  /// <exception cref="T:System.NotSupportedException">`activationAttributes` is not an empty array, and the type being created does not derive from `System.MarshalByRefObject`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does have the required `System.Security.Permissions.FileIOPermission`.</exception>
  /// <exception cref="T:System.BadImageFormatException">`assemblyFile` is not a valid assembly. -or- The common language runtime (CLR) version 2.0 or later is currently loaded, and `assemblyFile` was compiled for a version of the CLR that is later than the currently loaded version. Note that the .NET Framework versions 2.0, 3.0, and 3.5 all use CLR version 2.0.</exception>
  /// <returns>A handle that must be unwrapped to access the newly created object, or `null` for `System.Nullable` instances.</returns>
  public static ObjectHandle CreateInstanceFrom(string assemblyFile, string typeName, object[] activationAttributes);

  /// <summary>Creates an instance of the type designated by the specified generic type parameter, using the parameterless constructor.</summary>
  /// <exception cref="T:System.MissingMethodException">Cannot create an instance of an abstract class, or the type that is specified for `T` does not have a parameterless constructor. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MissingMemberException`, instead.</exception>
  /// <returns>A reference to the newly created object, or `null` for `System.Nullable` instances.</returns>
  public static T CreateInstance<T>();
}
