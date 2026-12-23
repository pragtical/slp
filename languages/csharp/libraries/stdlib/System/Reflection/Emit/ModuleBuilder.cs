using System.Reflection.Emit;

/// <summary>Defines and represents a module in a dynamic assembly.</summary>
public class ModuleBuilder : Module {

  /// <summary>Gets the dynamic assembly that defined this instance of `System.Reflection.Emit.ModuleBuilder`.</summary>
  /// <returns>The dynamic assembly that defined the current dynamic module.</returns>
  public Assembly Assembly { get; }

  /// <summary>Gets a `String` representing the fully qualified name and path to this module.</summary>
  /// <returns>The fully qualified module name.</returns>
  public string FullyQualifiedName { get; }

  /// <summary>Gets the metadata stream version.</summary>
  /// <returns>A 32-bit integer representing the metadata stream version. The high-order two bytes represent the major version number, and the low-order two bytes represent the minor version number.</returns>
  public int MDStreamVersion { get; }

  /// <summary>Gets a token that identifies the current dynamic module in metadata.</summary>
  /// <returns>An integer token that identifies the current module in metadata.</returns>
  public int MetadataToken { get; }

  /// <summary>Gets a universally unique identifier (UUID) that can be used to distinguish between two versions of a module.</summary>
  /// <returns>A `System.Guid` that can be used to distinguish between two versions of a module.</returns>
  public Guid ModuleVersionId { get; }

  /// <summary>A string that indicates that this is an in-memory module.</summary>
  /// <returns>Text that indicates that this is an in-memory module.</returns>
  public string Name { get; }

  /// <summary>Gets a string that represents the name of the dynamic module.</summary>
  /// <returns>The name of the dynamic module.</returns>
  public string ScopeName { get; }

  /// <summary>Completes the global function definitions and global data definitions for this dynamic module.</summary>
  /// <exception cref="T:System.InvalidOperationException">This method was called previously.</exception>
  public void CreateGlobalFunctions();

  /// <summary>Defines a document for source.</summary>
  /// <param name="url">The URL for the document.</param>
  /// <param name="language">The GUID that identifies the document language. This can be `System.Guid.Empty`.</param>
  /// <param name="languageVendor">The GUID that identifies the document language vendor. This can be `System.Guid.Empty`.</param>
  /// <param name="documentType">The GUID that identifies the document type. This can be `System.Guid.Empty`.</param>
  /// <exception cref="T:System.ArgumentNullException">`url` is `null`. This is a change from earlier versions of the .NET Framework.</exception>
  /// <exception cref="T:System.InvalidOperationException">This method is called on a dynamic module that is not a debug module.</exception>
  /// <returns>The defined document.</returns>
  public ISymbolDocumentWriter DefineDocument(string url, Guid language, Guid languageVendor, Guid documentType);

  /// <summary>Defines a document for source.</summary>
  /// <param name="url">The URL for the document.</param>
  /// <param name="language">The GUID that identifies the document language. This is optional.</param>
  /// <exception cref="T:System.ArgumentNullException">`url` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">This method is called on a dynamic module that is not a persisted module.</exception>
  /// <returns>The defined document.</returns>
  public ISymbolDocumentWriter DefineDocument(string url, Guid language = default);

  /// <summary>Defines an enumeration type that is a value type with a single non-static field called `value__` of the specified type.</summary>
  /// <param name="name">The full path of the enumeration type. `name` cannot contain embedded nulls.</param>
  /// <param name="visibility">The type attributes for the enumeration. The attributes are any bits defined by `System.Reflection.TypeAttributes.VisibilityMask`.</param>
  /// <param name="underlyingType">The underlying type for the enumeration. This must be a built-in integer type.</param>
  /// <exception cref="T:System.ArgumentException">Attributes other than visibility attributes are provided. -or- An enumeration with the given name exists in the parent assembly of this module. -or- The visibility attributes do not match the scope of the enumeration. For example, `System.Reflection.TypeAttributes.NestedPublic` is specified for `visibility`, but the enumeration is not a nested type.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The defined enumeration.</returns>
  public EnumBuilder DefineEnum(string name, TypeAttributes visibility, Type underlyingType);

  /// <summary>Defines a global method with the specified name, attributes, calling convention, return type, and parameter types.</summary>
  /// <param name="name">The name of the method. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the method. `attributes` must include `System.Reflection.MethodAttributes.Static`.</param>
  /// <param name="callingConvention">The calling convention for the method.</param>
  /// <param name="returnType">The return type of the method.</param>
  /// <param name="parameterTypes">The types of the method's parameters.</param>
  /// <exception cref="T:System.ArgumentException">The method is not static. That is, `attributes` does not include `System.Reflection.MethodAttributes.Static`. -or- An element in the `System.Type` array is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.ModuleBuilder.CreateGlobalFunctions` has been previously called.</exception>
  /// <returns>The defined global method.</returns>
  public MethodBuilder DefineGlobalMethod(string name, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] parameterTypes);

  /// <summary>Defines a global method with the specified name, attributes, calling convention, return type, custom modifiers for the return type, parameter types, and custom modifiers for the parameter types.</summary>
  /// <param name="name">The name of the method. `name` cannot contain embedded null characters.</param>
  /// <param name="attributes">The attributes of the method. `attributes` must include `System.Reflection.MethodAttributes.Static`.</param>
  /// <param name="callingConvention">The calling convention for the method.</param>
  /// <param name="returnType">The return type of the method.</param>
  /// <param name="requiredReturnTypeCustomModifiers">An array of types representing the required custom modifiers for the return type, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If the return type has no required custom modifiers, specify `null`.</param>
  /// <param name="optionalReturnTypeCustomModifiers">An array of types representing the optional custom modifiers for the return type, such as `System.Runtime.CompilerServices.IsConst` or `System.Runtime.CompilerServices.IsBoxed`. If the return type has no optional custom modifiers, specify `null`.</param>
  /// <param name="parameterTypes">The types of the method's parameters.</param>
  /// <param name="requiredParameterTypeCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding parameter of the global method. If a particular argument has no required custom modifiers, specify `null` instead of an array of types. If the global method has no arguments, or if none of the arguments have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="optionalParameterTypeCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding parameter. If a particular argument has no optional custom modifiers, specify `null` instead of an array of types. If the global method has no arguments, or if none of the arguments have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <exception cref="T:System.ArgumentException">The method is not static. That is, `attributes` does not include `System.Reflection.MethodAttributes.Static`. -or- An element in the `System.Type` array is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The `System.Reflection.Emit.ModuleBuilder.CreateGlobalFunctions` method has been previously called.</exception>
  /// <returns>The defined global method.</returns>
  public MethodBuilder DefineGlobalMethod(string name, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] requiredReturnTypeCustomModifiers, Type[] optionalReturnTypeCustomModifiers, Type[] parameterTypes, Type[][] requiredParameterTypeCustomModifiers, Type[][] optionalParameterTypeCustomModifiers);

  /// <summary>Defines a global method with the specified name, attributes, return type, and parameter types.</summary>
  /// <param name="name">The name of the method. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the method. `attributes` must include `System.Reflection.MethodAttributes.Static`.</param>
  /// <param name="returnType">The return type of the method.</param>
  /// <param name="parameterTypes">The types of the method's parameters.</param>
  /// <exception cref="T:System.ArgumentException">The method is not static. That is, `attributes` does not include `System.Reflection.MethodAttributes.Static`. -or- The length of `name` is zero -or- An element in the `System.Type` array is `null`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.ModuleBuilder.CreateGlobalFunctions` has been previously called.</exception>
  /// <returns>The defined global method.</returns>
  public MethodBuilder DefineGlobalMethod(string name, MethodAttributes attributes, Type returnType, Type[] parameterTypes);

  /// <summary>Defines an initialized data field in the .sdata section of the portable executable (PE) file.</summary>
  /// <param name="name">The name used to refer to the data. `name` cannot contain embedded nulls.</param>
  /// <param name="data">The binary large object (BLOB) of data.</param>
  /// <param name="attributes">The attributes for the field. The default is `Static`.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero. -or- The size of `data` is less than or equal to zero or greater than or equal to 0x3f0000.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` or `data` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.ModuleBuilder.CreateGlobalFunctions` has been previously called.</exception>
  /// <returns>A field to reference the data.</returns>
  public FieldBuilder DefineInitializedData(string name, byte[] data, FieldAttributes attributes);

  /// <summary>Defines a `PInvoke` method with the specified name, the name of the DLL in which the method is defined, the attributes of the method, the calling convention of the method, the return type of the method, the types of the parameters of the method, and the `PInvoke` flags.</summary>
  /// <param name="name">The name of the `PInvoke` method. `name` cannot contain embedded nulls.</param>
  /// <param name="dllName">The name of the DLL in which the `PInvoke` method is defined.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <param name="callingConvention">The method's calling convention.</param>
  /// <param name="returnType">The method's return type.</param>
  /// <param name="parameterTypes">The types of the method's parameters.</param>
  /// <param name="nativeCallConv">The native calling convention.</param>
  /// <param name="nativeCharSet">The method's native character set.</param>
  /// <exception cref="T:System.ArgumentException">The method is not static or if the containing type is an interface. -or- The method is abstract. -or- The method was previously defined.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` or `dllName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been previously created using `System.Reflection.Emit.TypeBuilder.CreateType`</exception>
  /// <returns>The defined `PInvoke` method.</returns>
  public MethodBuilder DefinePInvokeMethod(string name, string dllName, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] parameterTypes, CallingConvention nativeCallConv, CharSet nativeCharSet);

  /// <summary>Defines a `PInvoke` method with the specified name, the name of the DLL in which the method is defined, the attributes of the method, the calling convention of the method, the return type of the method, the types of the parameters of the method, and the `PInvoke` flags.</summary>
  /// <param name="name">The name of the `PInvoke` method. `name` cannot contain embedded nulls.</param>
  /// <param name="dllName">The name of the DLL in which the `PInvoke` method is defined.</param>
  /// <param name="entryName">The name of the entry point in the DLL.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <param name="callingConvention">The method's calling convention.</param>
  /// <param name="returnType">The method's return type.</param>
  /// <param name="parameterTypes">The types of the method's parameters.</param>
  /// <param name="nativeCallConv">The native calling convention.</param>
  /// <param name="nativeCharSet">The method's native character set.</param>
  /// <exception cref="T:System.ArgumentException">The method is not static or if the containing type is an interface or if the method is abstract of if the method was previously defined.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` or `dllName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been previously created using `System.Reflection.Emit.TypeBuilder.CreateType`</exception>
  /// <returns>The defined `PInvoke` method.</returns>
  public MethodBuilder DefinePInvokeMethod(string name, string dllName, string entryName, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] parameterTypes, CallingConvention nativeCallConv, CharSet nativeCharSet);

  /// <summary>Constructs a `TypeBuilder` for a private type with the specified name in this module.</summary>
  /// <param name="name">The full path of the type, including the namespace. `name` cannot contain embedded nulls.</param>
  /// <exception cref="T:System.ArgumentException">A type with the given name exists in the parent assembly of this module. -or- Nested type attributes are set on a type that is not nested.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A private type with the specified name.</returns>
  public TypeBuilder DefineType(string name);

  /// <summary>Constructs a `TypeBuilder` given the type name and the type attributes.</summary>
  /// <param name="name">The full path of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes of the defined type.</param>
  /// <exception cref="T:System.ArgumentException">A type with the given name exists in the parent assembly of this module. -or- Nested type attributes are set on a type that is not nested.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A `TypeBuilder` created with all of the requested attributes.</returns>
  public TypeBuilder DefineType(string name, TypeAttributes attr);

  /// <summary>Constructs a `TypeBuilder` given type name, its attributes, and the type that the defined type extends.</summary>
  /// <param name="name">The full path of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attribute to be associated with the type.</param>
  /// <param name="parent">The type that the defined type extends.</param>
  /// <exception cref="T:System.ArgumentException">A type with the given name exists in the parent assembly of this module. -or- Nested type attributes are set on a type that is not nested.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A `TypeBuilder` created with all of the requested attributes.</returns>
  public TypeBuilder DefineType(string name, TypeAttributes attr, Type parent);

  /// <summary>Constructs a `TypeBuilder` given the type name, the attributes, the type that the defined type extends, and the total size of the type.</summary>
  /// <param name="name">The full path of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes of the defined type.</param>
  /// <param name="parent">The type that the defined type extends.</param>
  /// <param name="typesize">The total size of the type.</param>
  /// <exception cref="T:System.ArgumentException">A type with the given name exists in the parent assembly of this module. -or- Nested type attributes are set on a type that is not nested.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A `TypeBuilder` object.</returns>
  public TypeBuilder DefineType(string name, TypeAttributes attr, Type parent, int typesize);

  /// <summary>Constructs a `TypeBuilder` given the type name, the attributes, the type that the defined type extends, and the packing size of the type.</summary>
  /// <param name="name">The full path of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes of the defined type.</param>
  /// <param name="parent">The type that the defined type extends.</param>
  /// <param name="packsize">The packing size of the type.</param>
  /// <exception cref="T:System.ArgumentException">A type with the given name exists in the parent assembly of this module. -or- Nested type attributes are set on a type that is not nested.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A `TypeBuilder` object.</returns>
  public TypeBuilder DefineType(string name, TypeAttributes attr, Type parent, PackingSize packsize);

  /// <summary>Constructs a `TypeBuilder` given the type name, attributes, the type that the defined type extends, the packing size of the defined type, and the total size of the defined type.</summary>
  /// <param name="name">The full path of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes of the defined type.</param>
  /// <param name="parent">The type that the defined type extends.</param>
  /// <param name="packingSize">The packing size of the type.</param>
  /// <param name="typesize">The total size of the type.</param>
  /// <exception cref="T:System.ArgumentException">A type with the given name exists in the parent assembly of this module. -or- Nested type attributes are set on a type that is not nested.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A `TypeBuilder` created with all of the requested attributes.</returns>
  public TypeBuilder DefineType(string name, TypeAttributes attr, Type parent, PackingSize packingSize, int typesize);

  /// <summary>Constructs a `TypeBuilder` given the type name, attributes, the type that the defined type extends, and the interfaces that the defined type implements.</summary>
  /// <param name="name">The full path of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes to be associated with the type.</param>
  /// <param name="parent">The type that the defined type extends.</param>
  /// <param name="interfaces">The list of interfaces that the type implements.</param>
  /// <exception cref="T:System.ArgumentException">A type with the given name exists in the parent assembly of this module. -or- Nested type attributes are set on a type that is not nested.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>A `TypeBuilder` created with all of the requested attributes.</returns>
  public TypeBuilder DefineType(string name, TypeAttributes attr, Type parent, Type[] interfaces);

  /// <summary>Defines an uninitialized data field in the .sdata section of the portable executable (PE) file.</summary>
  /// <param name="name">The name used to refer to the data. `name` cannot contain embedded nulls.</param>
  /// <param name="size">The size of the data field.</param>
  /// <param name="attributes">The attributes for the field.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero. -or- `size` is less than or equal to zero, or greater than or equal to 0x003f0000.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.ModuleBuilder.CreateGlobalFunctions` has been previously called.</exception>
  /// <returns>A field to reference the data.</returns>
  public FieldBuilder DefineUninitializedData(string name, int size, FieldAttributes attributes);

  /// <summary>Returns a value that indicates whether this instance is equal to the specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the named method on an array class.</summary>
  /// <param name="arrayClass">An array class.</param>
  /// <param name="methodName">The name of a method on the array class.</param>
  /// <param name="callingConvention">The method's calling convention.</param>
  /// <param name="returnType">The return type of the method.</param>
  /// <param name="parameterTypes">The types of the method's parameters.</param>
  /// <exception cref="T:System.ArgumentException">`arrayClass` is not an array.</exception>
  /// <exception cref="T:System.ArgumentNullException">`arrayClass` or `methodName` is `null`.</exception>
  /// <returns>The named method on an array class.</returns>
  public MethodInfo GetArrayMethod(Type arrayClass, string methodName, CallingConventions callingConvention, Type returnType, Type[] parameterTypes);

  /// <summary>Returns all the custom attributes that have been applied to the current `System.Reflection.Emit.ModuleBuilder`.</summary>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <returns>An array that contains the custom attributes; the array is empty if there are no attributes.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns all the custom attributes that have been applied to the current `System.Reflection.Emit.ModuleBuilder`, and that derive from a specified attribute type.</summary>
  /// <param name="attributeType">The base type from which attributes derive.</param>
  /// <param name="inherit">This argument is ignored for objects of this type.</param>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not a `System.Type` object supplied by the runtime. For example, `attributeType` is a `System.Reflection.Emit.TypeBuilder` object.</exception>
  /// <returns>An array that contains the custom attributes that are derived, at any level, from `attributeType`; the array is empty if there are no such attributes.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Returns information about the attributes that have been applied to the current `System.Reflection.Emit.ModuleBuilder`, expressed as `System.Reflection.CustomAttributeData` objects.</summary>
  /// <returns>A generic list of `System.Reflection.CustomAttributeData` objects representing data about the attributes that have been applied to the current module.</returns>
  public IList<CustomAttributeData> GetCustomAttributesData();

  /// <summary>Returns a module-level field, defined in the .sdata region of the portable executable (PE) file, that has the specified name and binding attributes.</summary>
  /// <param name="name">The field name.</param>
  /// <param name="bindingAttr">A combination of the `BindingFlags` bit flags used to control the search.</param>
  /// <exception cref="T:System.ArgumentNullException">The `name` parameter is `null`.</exception>
  /// <returns>A field that has the specified name and binding attributes, or `null` if the field does not exist.</returns>
  public FieldInfo GetField(string name, BindingFlags bindingAttr);

  /// <summary>Returns all fields defined in the .sdata region of the portable executable (PE) file that match the specified binding flags.</summary>
  /// <param name="bindingFlags">A combination of the `BindingFlags` bit flags used to control the search.</param>
  /// <returns>An array of fields that match the specified flags; the array is empty if no such fields exist.</returns>
  public FieldInfo[] GetFields(BindingFlags bindingFlags);

  /// <summary>When overridden in a derived class, returns the metadata token for the given `System.Reflection.FieldInfo` relative to the Module.</summary>
  /// <param name="field">The `System.Reflection.FieldInfo` for which to retrieve the token.</param>
  /// <returns>An integer representing the metadata token.</returns>
  public int GetFieldMetadataToken(FieldInfo field);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>When overridden in a derived class, returns the metadata token for the given `System.Reflection.ConstructorInfo` relative to the Module.</summary>
  /// <param name="constructor">The `System.Reflection.ConstructorInfo` for which to retrieve the token.</param>
  /// <returns>An integer representing the metadata token.</returns>
  public int GetMethodMetadataToken(ConstructorInfo constructor);

  /// <summary>When overridden in a derived class, returns the metadata token for the given `System.Reflection.MethodInfo` relative to the Module.</summary>
  /// <param name="method">The `System.Reflection.MethodInfo` for which to retrieve the token.</param>
  /// <returns>An integer representing the metadata token.</returns>
  public int GetMethodMetadataToken(MethodInfo method);

  /// <summary>Returns all the methods that have been defined at the module level for the current `System.Reflection.Emit.ModuleBuilder`, and that match the specified binding flags.</summary>
  /// <param name="bindingFlags">A combination of `BindingFlags` bit flags used to control the search.</param>
  /// <returns>An array that contains all the module-level methods that match `bindingFlags`.</returns>
  public MethodInfo[] GetMethods(BindingFlags bindingFlags);

  /// <summary>Gets a pair of values indicating the nature of the code in a module and the platform targeted by the module.</summary>
  /// <param name="peKind">When this method returns, a combination of the `System.Reflection.PortableExecutableKinds` values indicating the nature of the code in the module.</param>
  /// <param name="machine">When this method returns, one of the `System.Reflection.ImageFileMachine` values indicating the platform targeted by the module.</param>
  public void GetPEKind(out PortableExecutableKinds peKind, out ImageFileMachine machine);

  /// <summary>Gets the named type defined in the module.</summary>
  /// <param name="className">The name of the `System.Type` to get.</param>
  /// <exception cref="T:System.ArgumentException">Length of `className` is zero or is greater than 1023.</exception>
  /// <exception cref="T:System.ArgumentNullException">`className` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The requested `System.Type` is non-public and the caller does not have `System.Security.Permissions.ReflectionPermission` to reflect non-public objects outside the current assembly.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <exception cref="T:System.TypeLoadException">An error is encountered while loading the `System.Type`.</exception>
  /// <returns>The requested type, if the type is defined in this module; otherwise, `null`.</returns>
  public Type GetType(string className);

  /// <summary>Gets the named type defined in the module, optionally ignoring the case of the type name.</summary>
  /// <param name="className">The name of the `System.Type` to get.</param>
  /// <param name="ignoreCase">If `true`, the search is case-insensitive. If `false`, the search is case-sensitive.</param>
  /// <exception cref="T:System.ArgumentException">Length of `className` is zero or is greater than 1023.</exception>
  /// <exception cref="T:System.ArgumentNullException">`className` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The requested `System.Type` is non-public and the caller does not have `System.Security.Permissions.ReflectionPermission` to reflect non-public objects outside the current assembly.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <returns>The requested type, if the type is defined in this module; otherwise, `null`.</returns>
  public Type GetType(string className, bool ignoreCase);

  /// <summary>Gets the named type defined in the module, optionally ignoring the case of the type name. Optionally throws an exception if the type is not found.</summary>
  /// <param name="className">The name of the `System.Type` to get.</param>
  /// <param name="throwOnError">`true` to throw an exception if the type cannot be found; `false` to return `null`.</param>
  /// <param name="ignoreCase">If `true`, the search is case-insensitive. If `false`, the search is case-sensitive.</param>
  /// <exception cref="T:System.ArgumentException">Length of `className` is zero or is greater than 1023.</exception>
  /// <exception cref="T:System.ArgumentNullException">`className` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The requested `System.Type` is non-public and the caller does not have `System.Security.Permissions.ReflectionPermission` to reflect non-public objects outside the current assembly.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">A class initializer is invoked and throws an exception.</exception>
  /// <exception cref="T:System.TypeLoadException">`throwOnError` is `true` and the specified type is not found.</exception>
  /// <returns>The specified type, if the type is declared in this module; otherwise, `null`.</returns>
  public Type GetType(string className, bool throwOnError, bool ignoreCase);

  /// <summary>Returns all the classes defined within this module.</summary>
  /// <exception cref="T:System.Reflection.ReflectionTypeLoadException">One or more classes in a module could not be loaded.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>An array that contains the types defined within the module that is reflected by this instance.</returns>
  public Type[] GetTypes();

  /// <summary>When overridden in a derived class, returns the metadata token for the given `System.Type` relative to the Module.</summary>
  /// <param name="type">The `System.Type` for which to retrieve the token.</param>
  /// <returns>An integer representing the metadata token.</returns>
  public int GetTypeMetadataToken(Type type);

  /// <summary>When overridden in a derived class, returns the metadata token for the given `System.Reflection.Emit.SignatureHelper` relative to the Module.</summary>
  /// <param name="signature">The `System.Reflection.Emit.SignatureHelper` for which to retrieve the token.</param>
  /// <returns>An integer representing the metadata token.</returns>
  public int GetSignatureMetadataToken(SignatureHelper signature);

  /// <summary>When overridden in a derived class, returns the metadata token for the given `System.String` constant relative to the Module.</summary>
  /// <param name="stringConstant">The `System.String` constant for which to retrieve the token.</param>
  /// <returns>An integer representing the metadata token.</returns>
  public int GetStringMetadataToken(string stringConstant);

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

  /// <summary>Returns the field identified by the specified metadata token, in the context defined by the specified generic type parameters.</summary>
  /// <param name="metadataToken">A metadata token that identifies a field in the module.</param>
  /// <param name="genericTypeArguments">An array of `System.Type` objects representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="genericMethodArguments">An array of `System.Type` objects representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a field in the scope of the current module. -or- `metadataToken` identifies a field whose parent `TypeSpec` has a signature containing element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method), and the necessary generic type arguments were not supplied for either or both of `genericTypeArguments` and `genericMethodArguments`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Reflection.FieldInfo` object representing the field that is identified by the specified metadata token.</returns>
  public FieldInfo ResolveField(int metadataToken, Type[] genericTypeArguments, Type[] genericMethodArguments);

  /// <summary>Returns the type or member identified by the specified metadata token, in the context defined by the specified generic type parameters.</summary>
  /// <param name="metadataToken">A metadata token that identifies a type or member in the module.</param>
  /// <param name="genericTypeArguments">An array of `System.Type` objects representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="genericMethodArguments">An array of `System.Type` objects representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a type or member in the scope of the current module. -or- `metadataToken` is a `MethodSpec` or `TypeSpec` whose signature contains element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method), and the necessary generic type arguments were not supplied for either or both of `genericTypeArguments` and `genericMethodArguments`. -or- `metadataToken` identifies a property or event.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Reflection.MemberInfo` object representing the type or member that is identified by the specified metadata token.</returns>
  public MemberInfo ResolveMember(int metadataToken, Type[] genericTypeArguments, Type[] genericMethodArguments);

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

  /// <summary>Returns the type identified by the specified metadata token, in the context defined by the specified generic type parameters.</summary>
  /// <param name="metadataToken">A metadata token that identifies a type in the module.</param>
  /// <param name="genericTypeArguments">An array of `System.Type` objects representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="genericMethodArguments">An array of `System.Type` objects representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.ArgumentException">`metadataToken` is not a token for a type in the scope of the current module. -or- `metadataToken` is a `TypeSpec` whose signature contains element type `var` (a type parameter of a generic type) or `mvar` (a type parameter of a generic method), and the necessary generic type arguments were not supplied for either or both of `genericTypeArguments` and `genericMethodArguments`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`metadataToken` is not a valid token in the scope of the current module.</exception>
  /// <returns>A `System.Type` object representing the type that is identified by the specified metadata token.</returns>
  public Type ResolveType(int metadataToken, Type[] genericTypeArguments, Type[] genericMethodArguments);

  /// <summary>Applies a custom attribute to this module by using a specified binary large object (BLOB) that represents the attribute.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte BLOB representing the attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Applies a custom attribute to this module by using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class that specifies the custom attribute to apply.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);
}
