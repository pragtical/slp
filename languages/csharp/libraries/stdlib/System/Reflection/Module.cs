using System.Reflection;

/// <summary>Performs reflection on a module.</summary>
public class Module {

  /// <summary>A `TypeFilter` object that filters the list of types defined in this module based upon the name. This field is case-sensitive and read-only.</summary>
  public static TypeFilter FilterTypeName;

  /// <summary>A `TypeFilter` object that filters the list of types defined in this module based upon the name. This field is case-insensitive and read-only.</summary>
  public static TypeFilter FilterTypeNameIgnoreCase;

  /// <summary>Gets the appropriate `System.Reflection.Assembly` for this instance of `System.Reflection.Module`.</summary>
  /// <returns>An `Assembly` object.</returns>
  public Assembly Assembly { get; }

  /// <summary>Gets a collection that contains this module's custom attributes.</summary>
  /// <returns>A collection that contains this module's custom attributes.</returns>
  public IEnumerable<CustomAttributeData> CustomAttributes { get; }

  /// <summary>Gets a string representing the fully qualified name and path to this module.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permissions.</exception>
  /// <returns>The fully qualified module name.</returns>
  public string FullyQualifiedName { get; }

  /// <summary>Gets the metadata stream version.</summary>
  /// <returns>A 32-bit integer representing the metadata stream version. The high-order two bytes represent the major version number, and the low-order two bytes represent the minor version number.</returns>
  public int MDStreamVersion { get; }

  /// <summary>Gets a token that identifies the module in metadata.</summary>
  /// <returns>An integer token that identifies the current module in metadata.</returns>
  public int MetadataToken { get; }

  /// <summary>Gets a handle for the module.</summary>
  /// <returns>A `System.ModuleHandle` structure for the current module.</returns>
  public ModuleHandle ModuleHandle { get; }

  /// <summary>Gets a universally unique identifier (UUID) that can be used to distinguish between two versions of a module.</summary>
  /// <returns>A `System.Guid` that can be used to distinguish between two versions of a module.</returns>
  public Guid ModuleVersionId { get; }

  /// <summary>Gets a `String` representing the name of the module with the path removed.</summary>
  /// <returns>The module name with no path.</returns>
  public string Name { get; }

  /// <summary>Gets a string representing the name of the module.</summary>
  /// <returns>The module name.</returns>
  public string ScopeName { get; }

  /// <summary>Determines whether this module and the specified object are equal.</summary>
  /// <param name="o">The object to compare with this instance.</param>
  /// <returns>`true` if `o` is equal to this instance; otherwise, `false`.</returns>
  public bool Equals(object o);

  /// <summary>Returns an array of classes accepted by the given filter and filter criteria.</summary>
  /// <param name="filter">The delegate used to filter the classes.</param>
  /// <param name="filterCriteria">An Object used to filter the classes.</param>
  /// <exception cref="T:System.Reflection.ReflectionTypeLoadException">One or more classes in a module could not be loaded.</exception>
  /// <returns>An array of type `Type` containing classes that were accepted by the filter.</returns>
  public Type[] FindTypes(TypeFilter filter, object filterCriteria);

  /// <summary>Returns all custom attributes.</summary>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <returns>An array of type `Object` containing all custom attributes.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Gets custom attributes of the specified type.</summary>
  /// <param name="attributeType">The type of attribute to get.</param>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not a `System.Type` object supplied by the runtime. For example, `attributeType` is a `System.Reflection.Emit.TypeBuilder` object.</exception>
  /// <returns>An array of type `Object` containing all custom attributes of the specified type.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns a list of `System.Reflection.CustomAttributeData` objects for the current module, which can be used in the reflection-only context.</summary>
  /// <returns>A generic list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the current module.</returns>
  public IList<CustomAttributeData> GetCustomAttributesData();

  /// <summary>Returns a field having the specified name.</summary>
  /// <param name="name">The field name.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <returns>A `FieldInfo` object having the specified name, or `null` if the field does not exist.</returns>
  public FieldInfo GetField(string name);

  /// <summary>Returns a field having the specified name and binding attributes.</summary>
  /// <param name="name">The field name.</param>
  /// <param name="bindingAttr">One of the `BindingFlags` bit flags used to control the search.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <returns>A `FieldInfo` object having the specified name and binding attributes, or `null` if the field does not exist.</returns>
  public FieldInfo GetField(string name, BindingFlags bindingAttr);

  /// <summary>Returns the global fields defined on the module.</summary>
  /// <returns>An array of `System.Reflection.FieldInfo` objects representing the global fields defined on the module; if there are no global fields, an empty array is returned.</returns>
  public FieldInfo[] GetFields();

  /// <summary>Returns the global fields defined on the module that match the specified binding flags.</summary>
  /// <param name="bindingFlags">A bitwise combination of `System.Reflection.BindingFlags` values that limit the search.</param>
  /// <returns>An array of type `System.Reflection.FieldInfo` representing the global fields defined on the module that match the specified binding flags; if no global fields match the binding flags, an empty array is returned.</returns>
  public FieldInfo[] GetFields(BindingFlags bindingFlags);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Returns a method having the specified name.</summary>
  /// <param name="name">The method name.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A `MethodInfo` object having the specified name, or `null` if the method does not exist.</returns>
  public MethodInfo GetMethod(string name);

  /// <summary>Returns a method having the specified name, binding information, calling convention, and parameter types and modifiers.</summary>
  /// <param name="name">The method name.</param>
  /// <param name="bindingAttr">One of the `BindingFlags` bit flags used to control the search.</param>
  /// <param name="binder">An object that implements `Binder`, containing properties related to this method.</param>
  /// <param name="callConvention">The calling convention for the method.</param>
  /// <param name="types">The parameter types to search for.</param>
  /// <param name="modifiers">An array of parameter modifiers used to make binding work with parameter signatures in which the types have been modified.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`, `types` is `null`, or `types` (i) is `null`.</exception>
  /// <returns>A `MethodInfo` object in accordance with the specified criteria, or `null` if the method does not exist.</returns>
  public MethodInfo GetMethod(string name, BindingFlags bindingAttr, Binder binder, CallingConventions callConvention, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Returns a method having the specified name and parameter types.</summary>
  /// <param name="name">The method name.</param>
  /// <param name="types">The parameter types to search for.</param>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`, `types` is `null`, or `types` (i) is `null`.</exception>
  /// <returns>A `MethodInfo` object in accordance with the specified criteria, or `null` if the method does not exist.</returns>
  public MethodInfo GetMethod(string name, Type[] types);

  /// <summary>Returns the global methods defined on the module.</summary>
  /// <returns>An array of `System.Reflection.MethodInfo` objects representing all the global methods defined on the module; if there are no global methods, an empty array is returned.</returns>
  public MethodInfo[] GetMethods();

  /// <summary>Returns the global methods defined on the module that match the specified binding flags.</summary>
  /// <param name="bindingFlags">A bitwise combination of `System.Reflection.BindingFlags` values that limit the search.</param>
  /// <returns>An array of type `System.Reflection.MethodInfo` representing the global methods defined on the module that match the specified binding flags; if no global methods match the binding flags, an empty array is returned.</returns>
  public MethodInfo[] GetMethods(BindingFlags bindingFlags);

  /// <summary>Provides an `System.Runtime.Serialization.ISerializable` implementation for serialized objects.</summary>
  /// <param name="info">The information and data needed to serialize or deserialize an object.</param>
  /// <param name="context">The context for the serialization.</param>
  /// <exception cref="T:System.ArgumentNullException">`info` is `null`.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Gets a pair of values indicating the nature of the code in a module and the platform targeted by the module.</summary>
  /// <param name="peKind">When this method returns, a combination of the `System.Reflection.PortableExecutableKinds` values indicating the nature of the code in the module.</param>
  /// <param name="machine">When this method returns, one of the `System.Reflection.ImageFileMachine` values indicating the platform targeted by the module.</param>
  public void GetPEKind(out PortableExecutableKinds peKind, out ImageFileMachine machine);

  /// <summary>Returns the specified type, performing a case-sensitive search.</summary>
  /// <param name="className">The name of the type to locate. The name must be fully qualified with the namespace.</param>
  /// <exception cref="T:System.ArgumentNullException">`className` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The class initializers are invoked and an exception is thrown.</exception>
  /// <exception cref="T:System.ArgumentException">`className` is a zero-length string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`className` requires a dependent assembly that could not be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`className` requires a dependent assembly that was found but could not be loaded. -or- The current assembly was loaded into the reflection-only context, and `className` requires a dependent assembly that was not preloaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`className` requires a dependent assembly, but the file is not a valid assembly. -or- `className` requires a dependent assembly which was compiled for a version of the runtime later than the currently loaded version.</exception>
  /// <returns>A `Type` object representing the given type, if the type is in this module; otherwise, `null`.</returns>
  public Type GetType(string className);

  /// <summary>Returns the specified type, searching the module with the specified case sensitivity.</summary>
  /// <param name="className">The name of the type to locate. The name must be fully qualified with the namespace.</param>
  /// <param name="ignoreCase">`true` for case-insensitive search; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`className` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The class initializers are invoked and an exception is thrown.</exception>
  /// <exception cref="T:System.ArgumentException">`className` is a zero-length string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`className` requires a dependent assembly that could not be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`className` requires a dependent assembly that was found but could not be loaded. -or- The current assembly was loaded into the reflection-only context, and `className` requires a dependent assembly that was not preloaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`className` requires a dependent assembly, but the file is not a valid assembly. -or- `className` requires a dependent assembly which was compiled for a version of the runtime later than the currently loaded version.</exception>
  /// <returns>A `Type` object representing the given type, if the type is in this module; otherwise, `null`.</returns>
  public Type GetType(string className, bool ignoreCase);

  /// <summary>Returns the specified type, specifying whether to make a case-sensitive search of the module and whether to throw an exception if the type cannot be found.</summary>
  /// <param name="className">The name of the type to locate. The name must be fully qualified with the namespace.</param>
  /// <param name="throwOnError">`true` to throw an exception if the type cannot be found; `false` to return `null`.</param>
  /// <param name="ignoreCase">`true` for case-insensitive search; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`className` is `null`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The class initializers are invoked and an exception is thrown.</exception>
  /// <exception cref="T:System.ArgumentException">`className` is a zero-length string.</exception>
  /// <exception cref="T:System.TypeLoadException">`throwOnError` is `true`, and the type cannot be found.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">`className` requires a dependent assembly that could not be found.</exception>
  /// <exception cref="T:System.IO.FileLoadException">`className` requires a dependent assembly that was found but could not be loaded. -or- The current assembly was loaded into the reflection-only context, and `className` requires a dependent assembly that was not preloaded.</exception>
  /// <exception cref="T:System.BadImageFormatException">`className` requires a dependent assembly, but the file is not a valid assembly. -or- `className` requires a dependent assembly which was compiled for a version of the runtime later than the currently loaded version.</exception>
  /// <returns>A `System.Type` object representing the specified type, if the type is declared in this module; otherwise, `null`.</returns>
  public Type GetType(string className, bool throwOnError, bool ignoreCase);

  /// <summary>Returns all the types defined within this module.</summary>
  /// <exception cref="T:System.Reflection.ReflectionTypeLoadException">One or more classes in a module could not be loaded.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `Type` containing types defined within the module that is reflected by this instance.</returns>
  public Type[] GetTypes();

  /// <summary>Returns a value that indicates whether the specified attribute type has been applied to this module.</summary>
  /// <param name="attributeType">The type of custom attribute to test for.</param>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not a `System.Type` object supplied by the runtime. For example, `attributeType` is a `System.Reflection.Emit.TypeBuilder` object.</exception>
  /// <returns>`true` if one or more instances of `attributeType` have been applied to this module; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Gets a value indicating whether the object is a resource.</summary>
  /// <returns>`true` if the object is a resource; otherwise, `false`.</returns>
  public bool IsResource();

  /// <summary>Returns the field identified by the specified metadata token.</summary>
  /// <param name="metadataToken">A metadata token that identifies a field in the module.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a field in the scope of the current module. -or- `metadataToken` identifies a field whose parent `TypeSpec` has a signature containing element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Reflection.FieldInfo` object representing the field that is identified by the specified metadata token.</returns>
  public FieldInfo ResolveField(int metadataToken);

  /// <summary>Returns the field identified by the specified metadata token, in the context defined by the specified generic type parameters.</summary>
  /// <param name="metadataToken">A metadata token that identifies a field in the module.</param>
  /// <param name="genericTypeArguments">An array of `System.Type` objects representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="genericMethodArguments">An array of `System.Type` objects representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a field in the scope of the current module. -or- `metadataToken` identifies a field whose parent `TypeSpec` has a signature containing element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method), and the necessary generic type arguments were not supplied for either or both of `genericTypeArguments` and `genericMethodArguments`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Reflection.FieldInfo` object representing the field that is identified by the specified metadata token.</returns>
  public FieldInfo ResolveField(int metadataToken, Type[] genericTypeArguments, Type[] genericMethodArguments);

  /// <summary>Returns the type or member identified by the specified metadata token.</summary>
  /// <param name="metadataToken">A metadata token that identifies a type or member in the module.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a type or member in the scope of the current module. -or- `metadataToken` is a `MethodSpec` or `TypeSpec` whose signature contains element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method). -or- `metadataToken` identifies a property or event.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Reflection.MemberInfo` object representing the type or member that is identified by the specified metadata token.</returns>
  public MemberInfo ResolveMember(int metadataToken);

  /// <summary>Returns the type or member identified by the specified metadata token, in the context defined by the specified generic type parameters.</summary>
  /// <param name="metadataToken">A metadata token that identifies a type or member in the module.</param>
  /// <param name="genericTypeArguments">An array of `System.Type` objects representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="genericMethodArguments">An array of `System.Type` objects representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a type or member in the scope of the current module. -or- `metadataToken` is a `MethodSpec` or `TypeSpec` whose signature contains element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method), and the necessary generic type arguments were not supplied for either or both of `genericTypeArguments` and `genericMethodArguments`. -or- `metadataToken` identifies a property or event.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Reflection.MemberInfo` object representing the type or member that is identified by the specified metadata token.</returns>
  public MemberInfo ResolveMember(int metadataToken, Type[] genericTypeArguments, Type[] genericMethodArguments);

  /// <summary>Returns the method or constructor identified by the specified metadata token.</summary>
  /// <param name="metadataToken">A metadata token that identifies a method or constructor in the module.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a method or constructor in the scope of the current module. -or- `metadataToken` is a `MethodSpec` whose signature contains element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Reflection.MethodBase` object representing the method or constructor that is identified by the specified metadata token.</returns>
  public MethodBase ResolveMethod(int metadataToken);

  /// <summary>Returns the method or constructor identified by the specified metadata token, in the context defined by the specified generic type parameters.</summary>
  /// <param name="metadataToken">A metadata token that identifies a method or constructor in the module.</param>
  /// <param name="genericTypeArguments">An array of `System.Type` objects representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="genericMethodArguments">An array of `System.Type` objects representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a method or constructor in the scope of the current module. -or- `metadataToken` is a `MethodSpec` whose signature contains element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method), and the necessary generic type arguments were not supplied for either or both of `genericTypeArguments` and `genericMethodArguments`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Reflection.MethodBase` object representing the method that is identified by the specified metadata token.</returns>
  public MethodBase ResolveMethod(int metadataToken, Type[] genericTypeArguments, Type[] genericMethodArguments);

  /// <summary>Returns the signature blob identified by a metadata token.</summary>
  /// <param name="metadataToken">A metadata token that identifies a signature in the module.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a valid `MemberRef`, `MethodDef`, `TypeSpec`, signature, or `FieldDef` token in the scope of the current module.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>An array of bytes representing the signature blob.</returns>
  public byte[] ResolveSignature(int metadataToken);

  /// <summary>Returns the string identified by the specified metadata token.</summary>
  /// <param name="metadataToken">A metadata token that identifies a string in the string heap of the module.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a string in the scope of the current module.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.String` containing a string value from the metadata string heap.</returns>
  public string ResolveString(int metadataToken);

  /// <summary>Returns the type identified by the specified metadata token.</summary>
  /// <param name="metadataToken">A metadata token that identifies a type in the module.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a type in the scope of the current module. -or- `metadataToken` is a `TypeSpec` whose signature contains element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method).</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Type` object representing the type that is identified by the specified metadata token.</returns>
  public Type ResolveType(int metadataToken);

  /// <summary>Returns the type identified by the specified metadata token, in the context defined by the specified generic type parameters.</summary>
  /// <param name="metadataToken">A metadata token that identifies a type in the module.</param>
  /// <param name="genericTypeArguments">An array of `System.Type` objects representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="genericMethodArguments">An array of `System.Type` objects representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a type in the scope of the current module. -or- `metadataToken` is a `TypeSpec` whose signature contains element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method), and the necessary generic type arguments were not supplied for either or both of `genericTypeArguments` and `genericMethodArguments`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Type` object representing the type that is identified by the specified metadata token.</returns>
  public Type ResolveType(int metadataToken, Type[] genericTypeArguments, Type[] genericMethodArguments);

  /// <summary>Returns the name of the module.</summary>
  /// <returns>A `String` representing the name of this module.</returns>
  public string ToString();
}
