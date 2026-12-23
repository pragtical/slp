using System.Reflection.Emit;

/// <summary>Defines and creates new instances of classes during run time.</summary>
public class TypeBuilder : TypeInfo {

  /// <summary>Represents that total size for the type is not specified.</summary>
  public const int UnspecifiedTypeSize;

  /// <summary>Retrieves the dynamic assembly that contains this type definition.</summary>
  /// <returns>Read-only. Retrieves the dynamic assembly that contains this type definition.</returns>
  public Assembly Assembly { get; }

  /// <summary>Returns the full name of this type qualified by the display name of the assembly.</summary>
  /// <returns>Read-only. The full name of this type qualified by the display name of the assembly.</returns>
  public string AssemblyQualifiedName { get; }

  /// <summary>Retrieves the base type of this type.</summary>
  /// <returns>Read-only. Retrieves the base type of this type.</returns>
  public Type BaseType { get; }

  /// <summary>Gets the method that declared the current generic type parameter.</summary>
  /// <returns>A `System.Reflection.MethodBase` that represents the method that declared the current type, if the current type is a generic type parameter; otherwise, `null`.</returns>
  public MethodBase DeclaringMethod { get; }

  /// <summary>Returns the type that declared this type.</summary>
  /// <returns>Read-only. The type that declared this type.</returns>
  public Type DeclaringType { get; }

  /// <summary>Retrieves the full path of this type.</summary>
  /// <returns>Read-only. Retrieves the full path of this type.</returns>
  public string FullName { get; }

  /// <summary>Gets a value that indicates the covariance and special constraints of the current generic type parameter.</summary>
  /// <returns>A bitwise combination of `System.Reflection.GenericParameterAttributes` values that describes the covariance and special constraints of the current generic type parameter.</returns>
  public GenericParameterAttributes GenericParameterAttributes { get; }

  /// <summary>Gets the position of a type parameter in the type parameter list of the generic type that declared the parameter.</summary>
  /// <returns>If the current `System.Reflection.Emit.TypeBuilder` object represents a generic type parameter, the position of the type parameter in the type parameter list of the generic type that declared the parameter; otherwise, undefined.</returns>
  public int GenericParameterPosition { get; }

  /// <summary>Retrieves the GUID of this type.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported for incomplete types.</exception>
  /// <returns>Read-only. Retrieves the GUID of this type.</returns>
  public Guid GUID { get; }

  /// <summary>Gets a value that indicates whether the type is a byref-like structure.</summary>
  /// <returns>`true` if the `System.Type` is a byref-like structure; otherwise, `false`.</returns>
  public bool IsByRefLike { get; }

  /// <summary>Gets a value that indicates whether this object represents a constructed generic type.</summary>
  /// <returns>`true` if this object represents a constructed generic type; otherwise, `false`.</returns>
  public bool IsConstructedGenericType { get; }

  /// <summary>Gets a value indicating whether the current type is a generic type parameter.</summary>
  /// <returns>`true` if the current `System.Reflection.Emit.TypeBuilder` object represents a generic type parameter; otherwise, `false`.</returns>
  public bool IsGenericParameter { get; }

  /// <summary>Gets a value indicating whether the current type is a generic type.</summary>
  /// <returns>`true` if the type represented by the current `System.Reflection.Emit.TypeBuilder` object is generic; otherwise, `false`.</returns>
  public bool IsGenericType { get; }

  /// <summary>Gets a value indicating whether the current `System.Reflection.Emit.TypeBuilder` represents a generic type definition from which other generic types can be constructed.</summary>
  /// <returns>`true` if this `System.Reflection.Emit.TypeBuilder` object represents a generic type definition; otherwise, `false`.</returns>
  public bool IsGenericTypeDefinition { get; }

  /// <summary>Gets a value that indicates whether the current type is security-critical or security-safe-critical, and therefore can perform critical operations.</summary>
  /// <exception cref="T:System.NotSupportedException">The current dynamic type has not been created by calling the `System.Reflection.Emit.TypeBuilder.CreateType` method.</exception>
  /// <returns>`true` if the current type is security-critical or security-safe-critical; `false` if it is transparent.</returns>
  public bool IsSecurityCritical { get; }

  /// <summary>Gets a value that indicates whether the current type is security-safe-critical; that is, whether it can perform critical operations and can be accessed by transparent code.</summary>
  /// <exception cref="T:System.NotSupportedException">The current dynamic type has not been created by calling the `System.Reflection.Emit.TypeBuilder.CreateType` method.</exception>
  /// <returns>`true` if the current type is security-safe-critical; `false` if it is security-critical or transparent.</returns>
  public bool IsSecuritySafeCritical { get; }

  /// <summary>Gets a value that indicates whether the current type is transparent, and therefore cannot perform critical operations.</summary>
  /// <exception cref="T:System.NotSupportedException">The current dynamic type has not been created by calling the `System.Reflection.Emit.TypeBuilder.CreateType` method.</exception>
  /// <returns>`true` if the type is security-transparent; otherwise, `false`.</returns>
  public bool IsSecurityTransparent { get; }

  /// <summary>Access the `bool` property `TypeBuilder.IsSZArray`.</summary>
  public bool IsSZArray { get; }

  /// <summary>Access the `bool` property `TypeBuilder.IsTypeDefinition`.</summary>
  public bool IsTypeDefinition { get; }

  /// <summary>Gets a token that identifies the current dynamic module in metadata.</summary>
  /// <returns>An integer token that identifies the current module in metadata.</returns>
  public int MetadataToken { get; }

  /// <summary>Retrieves the dynamic module that contains this type definition.</summary>
  /// <returns>Read-only. Retrieves the dynamic module that contains this type definition.</returns>
  public Module Module { get; }

  /// <summary>Retrieves the name of this type.</summary>
  /// <returns>Read-only. Retrieves the `System.String` name of this type.</returns>
  public string Name { get; }

  /// <summary>Retrieves the namespace where this `TypeBuilder` is defined.</summary>
  /// <returns>Read-only. Retrieves the namespace where this `TypeBuilder` is defined.</returns>
  public string Namespace { get; }

  /// <summary>Retrieves the packing size of this type.</summary>
  /// <returns>Read-only. Retrieves the packing size of this type.</returns>
  public PackingSize PackingSize { get; }

  /// <summary>Returns the type that was used to obtain this type.</summary>
  /// <returns>Read-only. The type that was used to obtain this type.</returns>
  public Type ReflectedType { get; }

  /// <summary>Retrieves the total size of a type.</summary>
  /// <returns>Read-only. Retrieves this type's total size.</returns>
  public int Size { get; }

  /// <summary>Not supported in dynamic modules.</summary>
  /// <exception cref="T:System.NotSupportedException">Not supported in dynamic modules.</exception>
  /// <returns>Read-only.</returns>
  public RuntimeTypeHandle TypeHandle { get; }

  /// <summary>Returns the underlying system type for this `TypeBuilder`.</summary>
  /// <exception cref="T:System.InvalidOperationException">This type is an enumeration, but there is no underlying system type.</exception>
  /// <returns>Read-only. Returns the underlying system type.</returns>
  public Type UnderlyingSystemType { get; }

  /// <summary>Adds an interface that this type implements.</summary>
  /// <param name="interfaceType">The interface that this type implements.</param>
  /// <exception cref="T:System.ArgumentNullException">`interfaceType` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  public void AddInterfaceImplementation(Type interfaceType);

  /// <summary>Creates a `System.Type` object for the class. After defining fields and methods on the class, `CreateType` is called in order to load its `Type` object.</summary>
  /// <exception cref="T:System.InvalidOperationException">The enclosing type has not been created. -or- This type is non-abstract and contains an abstract method. -or- This type is not an abstract class or an interface and has a method without a method body.</exception>
  /// <exception cref="T:System.ArgumentException">Bad label content in `System.Reflection.Emit.ILGenerator`: You have defined a label without calling `System.Reflection.Emit.ILGenerator.MarkLabel(System.Reflection.Emit.Label)`.</exception>
  /// <exception cref="T:System.NotSupportedException">The type contains invalid Microsoft intermediate language (MSIL) code. -or- The branch target is specified using a 1-byte offset, but the target is at a distance greater than 127 bytes from the branch.</exception>
  /// <exception cref="T:System.TypeLoadException">The type cannot be loaded. For example, it contains a `static` method that has the calling convention `System.Reflection.CallingConventions.HasThis`.</exception>
  /// <returns>Returns the new `System.Type` object for this class.</returns>
  public Type CreateType();

  /// <summary>Gets a `System.Reflection.TypeInfo` object that represents this type.</summary>
  /// <returns>An object that represents this type.</returns>
  public TypeInfo CreateTypeInfo();

  /// <summary>Adds a new constructor to the type, with the given attributes and signature.</summary>
  /// <param name="attributes">The attributes of the constructor.</param>
  /// <param name="callingConvention">The calling convention of the constructor.</param>
  /// <param name="parameterTypes">The parameter types of the constructor.</param>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined constructor.</returns>
  public ConstructorBuilder DefineConstructor(MethodAttributes attributes, CallingConventions callingConvention, Type[] parameterTypes);

  /// <summary>Adds a new constructor to the type, with the given attributes, signature, and custom modifiers.</summary>
  /// <param name="attributes">The attributes of the constructor.</param>
  /// <param name="callingConvention">The calling convention of the constructor.</param>
  /// <param name="parameterTypes">The parameter types of the constructor.</param>
  /// <param name="requiredCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no required custom modifiers, specify `null` instead of an array of types. If none of the parameters have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="optionalCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no optional custom modifiers, specify `null` instead of an array of types. If none of the parameters have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <exception cref="T:System.ArgumentException">The size of `requiredCustomModifiers` or `optionalCustomModifiers` does not equal the size of `parameterTypes`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  /// <returns>The defined constructor.</returns>
  public ConstructorBuilder DefineConstructor(MethodAttributes attributes, CallingConventions callingConvention, Type[] parameterTypes, Type[][] requiredCustomModifiers, Type[][] optionalCustomModifiers);

  /// <summary>Defines the parameterless constructor. The constructor defined here will simply call the parameterless constructor of the parent.</summary>
  /// <param name="attributes">A `MethodAttributes` object representing the attributes to be applied to the constructor.</param>
  /// <exception cref="T:System.NotSupportedException">The parent type (base type) does not have a parameterless constructor.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  /// <returns>Returns the constructor.</returns>
  public ConstructorBuilder DefineDefaultConstructor(MethodAttributes attributes);

  /// <summary>Adds a new event to the type, with the given name, attributes and event type.</summary>
  /// <param name="name">The name of the event. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the event.</param>
  /// <param name="eventtype">The type of the event.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- `eventtype` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined event.</returns>
  public EventBuilder DefineEvent(string name, EventAttributes attributes, Type eventtype);

  /// <summary>Adds a new field to the type, with the given name, attributes, and field type.</summary>
  /// <param name="fieldName">The name of the field. `fieldName` cannot contain embedded nulls.</param>
  /// <param name="type">The type of the field.</param>
  /// <param name="attributes">The attributes of the field.</param>
  /// <exception cref="T:System.ArgumentException">The length of `fieldName` is zero. -or- `type` is System.Void. -or- A total size was specified for the parent class of this field.</exception>
  /// <exception cref="T:System.ArgumentNullException">`fieldName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined field.</returns>
  public FieldBuilder DefineField(string fieldName, Type type, FieldAttributes attributes);

  /// <summary>Adds a new field to the type, with the given name, attributes, field type, and custom modifiers.</summary>
  /// <param name="fieldName">The name of the field. `fieldName` cannot contain embedded nulls.</param>
  /// <param name="type">The type of the field.</param>
  /// <param name="requiredCustomModifiers">An array of types representing the required custom modifiers for the field, such as `Microsoft.VisualC.IsConstModifier`.</param>
  /// <param name="optionalCustomModifiers">An array of types representing the optional custom modifiers for the field, such as `Microsoft.VisualC.IsConstModifier`.</param>
  /// <param name="attributes">The attributes of the field.</param>
  /// <exception cref="T:System.ArgumentException">The length of `fieldName` is zero. -or- `type` is System.Void. -or- A total size was specified for the parent class of this field.</exception>
  /// <exception cref="T:System.ArgumentNullException">`fieldName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined field.</returns>
  public FieldBuilder DefineField(string fieldName, Type type, Type[] requiredCustomModifiers, Type[] optionalCustomModifiers, FieldAttributes attributes);

  /// <summary>Defines the generic type parameters for the current type, specifying their number and their names, and returns an array of `System.Reflection.Emit.GenericTypeParameterBuilder` objects that can be used to set their constraints.</summary>
  /// <param name="names">An array of names for the generic type parameters.</param>
  /// <exception cref="T:System.InvalidOperationException">Generic type parameters have already been defined for this type.</exception>
  /// <exception cref="T:System.ArgumentNullException">`names` is `null`. -or- An element of `names` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`names` is an empty array.</exception>
  /// <returns>An array of `System.Reflection.Emit.GenericTypeParameterBuilder` objects that can be used to define the constraints of the generic type parameters for the current type.</returns>
  public GenericTypeParameterBuilder[] DefineGenericParameters(params string[] names);

  /// <summary>Defines initialized data field in the .sdata section of the portable executable (PE) file.</summary>
  /// <param name="name">The name used to refer to the data. `name` cannot contain embedded nulls.</param>
  /// <param name="data">The blob of data.</param>
  /// <param name="attributes">The attributes for the field.</param>
  /// <exception cref="T:System.ArgumentException">Length of `name` is zero. -or- The size of the data is less than or equal to zero, or greater than or equal to 0x3f0000.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` or `data` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.Reflection.Emit.TypeBuilder.CreateType` has been previously called.</exception>
  /// <returns>A field to reference the data.</returns>
  public FieldBuilder DefineInitializedData(string name, byte[] data, FieldAttributes attributes);

  /// <summary>Adds a new method to the type, with the specified name and method attributes.</summary>
  /// <param name="name">The name of the method. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero. -or- The type of the parent of this method is an interface, and this method is not virtual (`Overridable` in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  /// <returns>A `System.Reflection.Emit.MethodBuilder` representing the newly defined method.</returns>
  public MethodBuilder DefineMethod(string name, MethodAttributes attributes);

  /// <summary>Adds a new method to the type, with the specified name, method attributes, and calling convention.</summary>
  /// <param name="name">The name of the method. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <param name="callingConvention">The calling convention of the method.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero. -or- The type of the parent of this method is an interface and this method is not virtual (`Overridable` in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  /// <returns>A `System.Reflection.Emit.MethodBuilder` representing the newly defined method.</returns>
  public MethodBuilder DefineMethod(string name, MethodAttributes attributes, CallingConventions callingConvention);

  /// <summary>Adds a new method to the type, with the specified name, method attributes, calling convention, and method signature.</summary>
  /// <param name="name">The name of the method. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <param name="callingConvention">The calling convention of the method.</param>
  /// <param name="returnType">The return type of the method.</param>
  /// <param name="parameterTypes">The types of the parameters of the method.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero. -or- The type of the parent of this method is an interface, and this method is not virtual (`Overridable` in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  /// <returns>A `System.Reflection.Emit.MethodBuilder` representing the newly defined method.</returns>
  public MethodBuilder DefineMethod(string name, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] parameterTypes);

  /// <summary>Adds a new method to the type, with the specified name, method attributes, calling convention, method signature, and custom modifiers.</summary>
  /// <param name="name">The name of the method. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <param name="callingConvention">The calling convention of the method.</param>
  /// <param name="returnType">The return type of the method.</param>
  /// <param name="returnTypeRequiredCustomModifiers">An array of types representing the required custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the method. If the return type has no required custom modifiers, specify `null`.</param>
  /// <param name="returnTypeOptionalCustomModifiers">An array of types representing the optional custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the method. If the return type has no optional custom modifiers, specify `null`.</param>
  /// <param name="parameterTypes">The types of the parameters of the method.</param>
  /// <param name="parameterTypeRequiredCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no required custom modifiers, specify `null` instead of an array of types. If none of the parameters have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="parameterTypeOptionalCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no optional custom modifiers, specify `null` instead of an array of types. If none of the parameters have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero. -or- The type of the parent of this method is an interface, and this method is not virtual (`Overridable` in Visual Basic). -or- The size of `parameterTypeRequiredCustomModifiers` or `parameterTypeOptionalCustomModifiers` does not equal the size of `parameterTypes`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  /// <returns>A `System.Reflection.Emit.MethodBuilder` object representing the newly added method.</returns>
  public MethodBuilder DefineMethod(string name, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] returnTypeRequiredCustomModifiers, Type[] returnTypeOptionalCustomModifiers, Type[] parameterTypes, Type[][] parameterTypeRequiredCustomModifiers, Type[][] parameterTypeOptionalCustomModifiers);

  /// <summary>Adds a new method to the type, with the specified name, method attributes, and method signature.</summary>
  /// <param name="name">The name of the method. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <param name="returnType">The return type of the method.</param>
  /// <param name="parameterTypes">The types of the parameters of the method.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero. -or- The type of the parent of this method is an interface, and this method is not virtual (`Overridable` in Visual Basic).</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  /// <returns>The defined method.</returns>
  public MethodBuilder DefineMethod(string name, MethodAttributes attributes, Type returnType, Type[] parameterTypes);

  /// <summary>Specifies a given method body that implements a given method declaration, potentially with a different name.</summary>
  /// <param name="methodInfoBody">The method body to be used. This should be a `MethodBuilder` object.</param>
  /// <param name="methodInfoDeclaration">The method whose declaration is to be used.</param>
  /// <exception cref="T:System.ArgumentException">`methodInfoBody` does not belong to this class.</exception>
  /// <exception cref="T:System.ArgumentNullException">`methodInfoBody` or `methodInfoDeclaration` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- The declaring type of `methodInfoBody` is not the type represented by this `System.Reflection.Emit.TypeBuilder`.</exception>
  public void DefineMethodOverride(MethodInfo methodInfoBody, MethodInfo methodInfoDeclaration);

  /// <summary>Defines a nested type, given its name.</summary>
  /// <param name="name">The short name of the type. `name` cannot contain embedded nulls.</param>
  /// <exception cref="T:System.ArgumentException">Length of `name` is zero or greater than 1023. -or- This operation would create a type with a duplicate `System.Reflection.Emit.TypeBuilder.FullName` in the current assembly.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The defined nested type.</returns>
  public TypeBuilder DefineNestedType(string name);

  /// <summary>Defines a nested type, given its name and attributes.</summary>
  /// <param name="name">The short name of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes of the type.</param>
  /// <exception cref="T:System.ArgumentException">The nested attribute is not specified. -or- This type is sealed. -or- This type is an array. -or- This type is an interface, but the nested type is not an interface. -or- The length of `name` is zero or greater than 1023. -or- This operation would create a type with a duplicate `System.Reflection.Emit.TypeBuilder.FullName` in the current assembly.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The defined nested type.</returns>
  public TypeBuilder DefineNestedType(string name, TypeAttributes attr);

  /// <summary>Defines a nested type, given its name, attributes, and the type that it extends.</summary>
  /// <param name="name">The short name of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes of the type.</param>
  /// <param name="parent">The type that the nested type extends.</param>
  /// <exception cref="T:System.ArgumentException">The nested attribute is not specified. -or- This type is sealed. -or- This type is an array. -or- This type is an interface, but the nested type is not an interface. -or- The length of `name` is zero or greater than 1023. -or- This operation would create a type with a duplicate `System.Reflection.Emit.TypeBuilder.FullName` in the current assembly.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The defined nested type.</returns>
  public TypeBuilder DefineNestedType(string name, TypeAttributes attr, Type parent);

  /// <summary>Defines a nested type, given its name, attributes, the total size of the type, and the type that it extends.</summary>
  /// <param name="name">The short name of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes of the type.</param>
  /// <param name="parent">The type that the nested type extends.</param>
  /// <param name="typeSize">The total size of the type.</param>
  /// <exception cref="T:System.ArgumentException">The nested attribute is not specified. -or- This type is sealed. -or- This type is an array. -or- This type is an interface, but the nested type is not an interface. -or- The length of `name` is zero or greater than 1023. -or- This operation would create a type with a duplicate `System.Reflection.Emit.TypeBuilder.FullName` in the current assembly.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The defined nested type.</returns>
  public TypeBuilder DefineNestedType(string name, TypeAttributes attr, Type parent, int typeSize);

  /// <summary>Defines a nested type, given its name, attributes, the type that it extends, and the packing size.</summary>
  /// <param name="name">The short name of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes of the type.</param>
  /// <param name="parent">The type that the nested type extends.</param>
  /// <param name="packSize">The packing size of the type.</param>
  /// <exception cref="T:System.ArgumentException">The nested attribute is not specified. -or- This type is sealed. -or- This type is an array. -or- This type is an interface, but the nested type is not an interface. -or- The length of `name` is zero or greater than 1023. -or- This operation would create a type with a duplicate `System.Reflection.Emit.TypeBuilder.FullName` in the current assembly.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <returns>The defined nested type.</returns>
  public TypeBuilder DefineNestedType(string name, TypeAttributes attr, Type parent, PackingSize packSize);

  /// <summary>Defines a nested type, given its name, attributes, size, and the type that it extends.</summary>
  /// <param name="name">The short name of the type. `name` cannot contain embedded null values.</param>
  /// <param name="attr">The attributes of the type.</param>
  /// <param name="parent">The type that the nested type extends.</param>
  /// <param name="packSize">The packing size of the type.</param>
  /// <param name="typeSize">The total size of the type.</param>
  /// <returns>The defined nested type.</returns>
  public TypeBuilder DefineNestedType(string name, TypeAttributes attr, Type parent, PackingSize packSize, int typeSize);

  /// <summary>Defines a nested type, given its name, attributes, the type that it extends, and the interfaces that it implements.</summary>
  /// <param name="name">The short name of the type. `name` cannot contain embedded nulls.</param>
  /// <param name="attr">The attributes of the type.</param>
  /// <param name="parent">The type that the nested type extends.</param>
  /// <param name="interfaces">The interfaces that the nested type implements.</param>
  /// <exception cref="T:System.ArgumentException">The nested attribute is not specified. -or- This type is sealed. -or- This type is an array. -or- This type is an interface, but the nested type is not an interface. -or- The length of `name` is zero or greater than 1023. -or- This operation would create a type with a duplicate `System.Reflection.Emit.TypeBuilder.FullName` in the current assembly.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- An element of the `interfaces` array is `null`.</exception>
  /// <returns>The defined nested type.</returns>
  public TypeBuilder DefineNestedType(string name, TypeAttributes attr, Type parent, Type[] interfaces);

  /// <summary>Defines a `PInvoke` method given its name, the name of the DLL in which the method is defined, the attributes of the method, the calling convention of the method, the return type of the method, the types of the parameters of the method, and the `PInvoke` flags.</summary>
  /// <param name="name">The name of the `PInvoke` method. `name` cannot contain embedded nulls.</param>
  /// <param name="dllName">The name of the DLL in which the `PInvoke` method is defined.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <param name="callingConvention">The method's calling convention.</param>
  /// <param name="returnType">The method's return type.</param>
  /// <param name="parameterTypes">The types of the method's parameters.</param>
  /// <param name="nativeCallConv">The native calling convention.</param>
  /// <param name="nativeCharSet">The method's native character set.</param>
  /// <exception cref="T:System.ArgumentException">The method is not static. -or- The parent type is an interface. -or- The method is abstract. -or- The method was previously defined. -or- The length of `name` or `dllName` is zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` or `dllName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined `PInvoke` method.</returns>
  public MethodBuilder DefinePInvokeMethod(string name, string dllName, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] parameterTypes, CallingConvention nativeCallConv, CharSet nativeCharSet);

  /// <summary>Defines a `PInvoke` method given its name, the name of the DLL in which the method is defined, the name of the entry point, the attributes of the method, the calling convention of the method, the return type of the method, the types of the parameters of the method, and the `PInvoke` flags.</summary>
  /// <param name="name">The name of the `PInvoke` method. `name` cannot contain embedded nulls.</param>
  /// <param name="dllName">The name of the DLL in which the `PInvoke` method is defined.</param>
  /// <param name="entryName">The name of the entry point in the DLL.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <param name="callingConvention">The method's calling convention.</param>
  /// <param name="returnType">The method's return type.</param>
  /// <param name="parameterTypes">The types of the method's parameters.</param>
  /// <param name="nativeCallConv">The native calling convention.</param>
  /// <param name="nativeCharSet">The method's native character set.</param>
  /// <exception cref="T:System.ArgumentException">The method is not static. -or- The parent type is an interface. -or- The method is abstract. -or- The method was previously defined. -or- The length of `name`, `dllName`, or `entryName` is zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name`, `dllName`, or `entryName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined `PInvoke` method.</returns>
  public MethodBuilder DefinePInvokeMethod(string name, string dllName, string entryName, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] parameterTypes, CallingConvention nativeCallConv, CharSet nativeCharSet);

  /// <summary>Defines a `PInvoke` method given its name, the name of the DLL in which the method is defined, the name of the entry point, the attributes of the method, the calling convention of the method, the return type of the method, the types of the parameters of the method, the `PInvoke` flags, and custom modifiers for the parameters and return type.</summary>
  /// <param name="name">The name of the `PInvoke` method. `name` cannot contain embedded nulls.</param>
  /// <param name="dllName">The name of the DLL in which the `PInvoke` method is defined.</param>
  /// <param name="entryName">The name of the entry point in the DLL.</param>
  /// <param name="attributes">The attributes of the method.</param>
  /// <param name="callingConvention">The method's calling convention.</param>
  /// <param name="returnType">The method's return type.</param>
  /// <param name="returnTypeRequiredCustomModifiers">An array of types representing the required custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the method. If the return type has no required custom modifiers, specify `null`.</param>
  /// <param name="returnTypeOptionalCustomModifiers">An array of types representing the optional custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the method. If the return type has no optional custom modifiers, specify `null`.</param>
  /// <param name="parameterTypes">The types of the method's parameters.</param>
  /// <param name="parameterTypeRequiredCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no required custom modifiers, specify `null` instead of an array of types. If none of the parameters have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="parameterTypeOptionalCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no optional custom modifiers, specify `null` instead of an array of types. If none of the parameters have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="nativeCallConv">The native calling convention.</param>
  /// <param name="nativeCharSet">The method's native character set.</param>
  /// <exception cref="T:System.ArgumentException">The method is not static. -or- The parent type is an interface. -or- The method is abstract. -or- The method was previously defined. -or- The length of `name`, `dllName`, or `entryName` is zero. -or- The size of `parameterTypeRequiredCustomModifiers` or `parameterTypeOptionalCustomModifiers` does not equal the size of `parameterTypes`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name`, `dllName`, or `entryName` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  /// <returns>A `System.Reflection.Emit.MethodBuilder` representing the defined `PInvoke` method.</returns>
  public MethodBuilder DefinePInvokeMethod(string name, string dllName, string entryName, MethodAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] returnTypeRequiredCustomModifiers, Type[] returnTypeOptionalCustomModifiers, Type[] parameterTypes, Type[][] parameterTypeRequiredCustomModifiers, Type[][] parameterTypeOptionalCustomModifiers, CallingConvention nativeCallConv, CharSet nativeCharSet);

  /// <summary>Adds a new property to the type, with the given name, attributes, calling convention, and property signature.</summary>
  /// <param name="name">The name of the property. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the property.</param>
  /// <param name="callingConvention">The calling convention of the property accessors.</param>
  /// <param name="returnType">The return type of the property.</param>
  /// <param name="parameterTypes">The types of the parameters of the property.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- Any of the elements of the `parameterTypes` array is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined property.</returns>
  public PropertyBuilder DefineProperty(string name, PropertyAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] parameterTypes);

  /// <summary>Adds a new property to the type, with the given name, calling convention, property signature, and custom modifiers.</summary>
  /// <param name="name">The name of the property. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the property.</param>
  /// <param name="callingConvention">The calling convention of the property accessors.</param>
  /// <param name="returnType">The return type of the property.</param>
  /// <param name="returnTypeRequiredCustomModifiers">An array of types representing the required custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the property. If the return type has no required custom modifiers, specify `null`.</param>
  /// <param name="returnTypeOptionalCustomModifiers">An array of types representing the optional custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the property. If the return type has no optional custom modifiers, specify `null`.</param>
  /// <param name="parameterTypes">The types of the parameters of the property.</param>
  /// <param name="parameterTypeRequiredCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no required custom modifiers, specify `null` instead of an array of types. If none of the parameters have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="parameterTypeOptionalCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no optional custom modifiers, specify `null` instead of an array of types. If none of the parameters have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- Any of the elements of the `parameterTypes` array is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined property.</returns>
  public PropertyBuilder DefineProperty(string name, PropertyAttributes attributes, CallingConventions callingConvention, Type returnType, Type[] returnTypeRequiredCustomModifiers, Type[] returnTypeOptionalCustomModifiers, Type[] parameterTypes, Type[][] parameterTypeRequiredCustomModifiers, Type[][] parameterTypeOptionalCustomModifiers);

  /// <summary>Adds a new property to the type, with the given name and property signature.</summary>
  /// <param name="name">The name of the property. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the property.</param>
  /// <param name="returnType">The return type of the property.</param>
  /// <param name="parameterTypes">The types of the parameters of the property.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`. -or- Any of the elements of the `parameterTypes` array is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined property.</returns>
  public PropertyBuilder DefineProperty(string name, PropertyAttributes attributes, Type returnType, Type[] parameterTypes);

  /// <summary>Adds a new property to the type, with the given name, property signature, and custom modifiers.</summary>
  /// <param name="name">The name of the property. `name` cannot contain embedded nulls.</param>
  /// <param name="attributes">The attributes of the property.</param>
  /// <param name="returnType">The return type of the property.</param>
  /// <param name="returnTypeRequiredCustomModifiers">An array of types representing the required custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the property. If the return type has no required custom modifiers, specify `null`.</param>
  /// <param name="returnTypeOptionalCustomModifiers">An array of types representing the optional custom modifiers, such as `System.Runtime.CompilerServices.IsConst`, for the return type of the property. If the return type has no optional custom modifiers, specify `null`.</param>
  /// <param name="parameterTypes">The types of the parameters of the property.</param>
  /// <param name="parameterTypeRequiredCustomModifiers">An array of arrays of types. Each array of types represents the required custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no required custom modifiers, specify `null` instead of an array of types. If none of the parameters have required custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <param name="parameterTypeOptionalCustomModifiers">An array of arrays of types. Each array of types represents the optional custom modifiers for the corresponding parameter, such as `System.Runtime.CompilerServices.IsConst`. If a particular parameter has no optional custom modifiers, specify `null` instead of an array of types. If none of the parameters have optional custom modifiers, specify `null` instead of an array of arrays.</param>
  /// <exception cref="T:System.ArgumentException">The length of `name` is zero.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null` -or- Any of the elements of the `parameterTypes` array is `null`</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>The defined property.</returns>
  public PropertyBuilder DefineProperty(string name, PropertyAttributes attributes, Type returnType, Type[] returnTypeRequiredCustomModifiers, Type[] returnTypeOptionalCustomModifiers, Type[] parameterTypes, Type[][] parameterTypeRequiredCustomModifiers, Type[][] parameterTypeOptionalCustomModifiers);

  /// <summary>Defines the initializer for this type.</summary>
  /// <exception cref="T:System.InvalidOperationException">The containing type has been previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>Returns a type initializer.</returns>
  public ConstructorBuilder DefineTypeInitializer();

  /// <summary>Defines an uninitialized data field in the `.sdata` section of the portable executable (PE) file.</summary>
  /// <param name="name">The name used to refer to the data. `name` cannot contain embedded nulls.</param>
  /// <param name="size">The size of the data field.</param>
  /// <param name="attributes">The attributes for the field.</param>
  /// <exception cref="T:System.ArgumentException">Length of `name` is zero. -or- `size` is less than or equal to zero, or greater than or equal to 0x003f0000.</exception>
  /// <exception cref="T:System.ArgumentNullException">`name` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`.</exception>
  /// <returns>A field to reference the data.</returns>
  public FieldBuilder DefineUninitializedData(string name, int size, FieldAttributes attributes);

  /// <summary>Returns the constructor of the specified constructed generic type that corresponds to the specified constructor of the generic type definition.</summary>
  /// <param name="type">The constructed generic type whose constructor is returned.</param>
  /// <param name="constructor">A constructor on the generic type definition of `type`, which specifies which constructor of `type` to return.</param>
  /// <exception cref="T:System.ArgumentException">`type` does not represent a generic type. -or- `type` is not of type `System.Reflection.Emit.TypeBuilder`. -or- The declaring type of `constructor` is not a generic type definition. -or- The declaring type of `constructor` is not the generic type definition of `type`.</exception>
  /// <returns>A `System.Reflection.ConstructorInfo` object that represents the constructor of `type` corresponding to `constructor`, which specifies a constructor belonging to the generic type definition of `type`.</returns>
  public static ConstructorInfo GetConstructor(Type type, ConstructorInfo constructor);

  /// <summary>Returns an array of `System.Reflection.ConstructorInfo` objects representing the public and non-public constructors defined for this class, as specified.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags` as in `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns an array of `System.Reflection.ConstructorInfo` objects representing the specified constructors defined for this class. If no constructors are defined, an empty array is returned.</returns>
  public ConstructorInfo[] GetConstructors(BindingFlags bindingAttr);

  /// <summary>Returns all the custom attributes defined for this type.</summary>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported for incomplete types. Retrieve the type using `System.Type.GetType` and call `System.Reflection.MemberInfo.GetCustomAttributes(System.Boolean)` on the returned `System.Type`.</exception>
  /// <returns>Returns an array of objects representing all the custom attributes of this type.</returns>
  public object[] GetCustomAttributes(bool inherit);

  /// <summary>Returns all the custom attributes of the current type that are assignable to a specified type.</summary>
  /// <param name="attributeType">The type of attribute to search for. Only attributes that are assignable to this type are returned.</param>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported for incomplete types. Retrieve the type using `System.Type.GetType` and call `System.Reflection.MemberInfo.GetCustomAttributes(System.Boolean)` on the returned `System.Type`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The type must be a type provided by the underlying runtime system.</exception>
  /// <returns>An array of custom attributes defined on the current type.</returns>
  public object[] GetCustomAttributes(Type attributeType, bool inherit);

  /// <summary>Calling this method always throws `System.NotSupportedException`.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>This method is not supported. No value is returned.</returns>
  public Type GetElementType();

  /// <summary>Returns the event with the specified name.</summary>
  /// <param name="name">The name of the event to search for.</param>
  /// <param name="bindingAttr">A bitwise combination of `System.Reflection.BindingFlags` values that limits the search.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>An `System.Reflection.EventInfo` object representing the event declared or inherited by this type with the specified name, or `null` if there are no matches.</returns>
  public EventInfo GetEvent(string name, BindingFlags bindingAttr);

  /// <summary>Returns the public events declared or inherited by this type.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns an array of `System.Reflection.EventInfo` objects representing the public events declared or inherited by this type. An empty array is returned if there are no public events.</returns>
  public EventInfo[] GetEvents();

  /// <summary>Returns the public and non-public events that are declared by this type.</summary>
  /// <param name="bindingAttr">A bitwise combination of `System.Reflection.BindingFlags` values that limits the search.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns an array of `System.Reflection.EventInfo` objects representing the events declared or inherited by this type that match the specified binding flags. An empty array is returned if there are no matching events.</returns>
  public EventInfo[] GetEvents(BindingFlags bindingAttr);

  /// <summary>Returns the field specified by the given name.</summary>
  /// <param name="name">The name of the field to get.</param>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags` as in `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns the `System.Reflection.FieldInfo` object representing the field declared or inherited by this type with the specified name and public or non-public modifier. If there are no matches then `null` is returned.</returns>
  public FieldInfo GetField(string name, BindingFlags bindingAttr);

  /// <summary>Returns the field of the specified constructed generic type that corresponds to the specified field of the generic type definition.</summary>
  /// <param name="type">The constructed generic type whose field is returned.</param>
  /// <param name="field">A field on the generic type definition of `type`, which specifies which field of `type` to return.</param>
  /// <exception cref="T:System.ArgumentException">`type` does not represent a generic type. -or- `type` is not of type `System.Reflection.Emit.TypeBuilder`. -or- The declaring type of `field` is not a generic type definition. -or- The declaring type of `field` is not the generic type definition of `type`.</exception>
  /// <returns>A `System.Reflection.FieldInfo` object that represents the field of `type` corresponding to `field`, which specifies a field belonging to the generic type definition of `type`.</returns>
  public static FieldInfo GetField(Type type, FieldInfo field);

  /// <summary>Returns the public and non-public fields that are declared by this type.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags` : `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns an array of `System.Reflection.FieldInfo` objects representing the public and non-public fields declared or inherited by this type. An empty array is returned if there are no fields, as specified.</returns>
  public FieldInfo[] GetFields(BindingFlags bindingAttr);

  /// <summary>Returns an array of `System.Type` objects representing the type arguments of a generic type or the type parameters of a generic type definition.</summary>
  /// <returns>An array of `System.Type` objects. The elements of the array represent the type arguments of a generic type or the type parameters of a generic type definition.</returns>
  public Type[] GetGenericArguments();

  /// <summary>Returns a `System.Type` object that represents a generic type definition from which the current type can be obtained.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type is not generic. That is, `System.Reflection.Emit.TypeBuilder.IsGenericType` returns `false`.</exception>
  /// <returns>A `System.Type` object representing a generic type definition from which the current type can be obtained.</returns>
  public Type GetGenericTypeDefinition();

  /// <summary>Returns the interface implemented (directly or indirectly) by this class with the fully qualified name matching the given interface name.</summary>
  /// <param name="name">The name of the interface.</param>
  /// <param name="ignoreCase">If `true`, the search is case-insensitive. If `false`, the search is case-sensitive.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns a `System.Type` object representing the implemented interface. Returns null if no interface matching name is found.</returns>
  public Type GetInterface(string name, bool ignoreCase);

  /// <summary>Returns an interface mapping for the requested interface.</summary>
  /// <param name="interfaceType">The `System.Type` of the interface for which the mapping is to be retrieved.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns the requested interface mapping.</returns>
  public InterfaceMapping GetInterfaceMap(Type interfaceType);

  /// <summary>Returns an array of all the interfaces implemented on this type and its base types.</summary>
  /// <returns>Returns an array of `System.Type` objects representing the implemented interfaces. If none are defined, an empty array is returned.</returns>
  public Type[] GetInterfaces();

  /// <summary>Returns all the public and non-public members declared or inherited by this type, as specified.</summary>
  /// <param name="name">The name of the member.</param>
  /// <param name="type">The type of the member to return.</param>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags`, as in `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns an array of `System.Reflection.MemberInfo` objects representing the public and non-public members defined on this type if `nonPublic` is used; otherwise, only the public members are returned.</returns>
  public MemberInfo[] GetMember(string name, MemberTypes type, BindingFlags bindingAttr);

  /// <summary>Returns the members for the public and non-public members declared or inherited by this type.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags`, such as `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns an array of `System.Reflection.MemberInfo` objects representing the public and non-public members declared or inherited by this type. An empty array is returned if there are no matching members.</returns>
  public MemberInfo[] GetMembers(BindingFlags bindingAttr);

  /// <summary>Returns the method of the specified constructed generic type that corresponds to the specified method of the generic type definition.</summary>
  /// <param name="type">The constructed generic type whose method is returned.</param>
  /// <param name="method">A method on the generic type definition of `type`, which specifies which method of `type` to return.</param>
  /// <exception cref="T:System.ArgumentException">`method` is a generic method that is not a generic method definition. -or- `type` does not represent a generic type. -or- `type` is not of type `System.Reflection.Emit.TypeBuilder`. -or- The declaring type of `method` is not a generic type definition. -or- The declaring type of `method` is not the generic type definition of `type`.</exception>
  /// <returns>A `System.Reflection.MethodInfo` object that represents the method of `type` corresponding to `method`, which specifies a method belonging to the generic type definition of `type`.</returns>
  public static MethodInfo GetMethod(Type type, MethodInfo method);

  /// <summary>Returns all the public and non-public methods declared or inherited by this type, as specified.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags` as in `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns an array of `System.Reflection.MethodInfo` objects representing the public and non-public methods defined on this type if `nonPublic` is used; otherwise, only the public methods are returned.</returns>
  public MethodInfo[] GetMethods(BindingFlags bindingAttr);

  /// <summary>Returns the public and non-public nested types that are declared by this type.</summary>
  /// <param name="name">The `System.String` containing the name of the nested type to get.</param>
  /// <param name="bindingAttr">A bitmask comprised of one or more `System.Reflection.BindingFlags` that specify how the search is conducted. -or- Zero, to conduct a case-sensitive search for public methods.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>A `System.Type` object representing the nested type that matches the specified requirements, if found; otherwise, `null`.</returns>
  public Type GetNestedType(string name, BindingFlags bindingAttr);

  /// <summary>Returns the public and non-public nested types that are declared or inherited by this type.</summary>
  /// <param name="bindingAttr">This must be a bit flag from `System.Reflection.BindingFlags`, as in `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>An array of `System.Type` objects representing all the types nested within the current `System.Type` that match the specified binding constraints. An empty array of type `System.Type`, if no types are nested within the current `System.Type`, or if none of the nested types match the binding constraints.</returns>
  public Type[] GetNestedTypes(BindingFlags bindingAttr);

  /// <summary>Call `GetNullableUnderlyingType()` to obtain a `Type` value.</summary>
  public Type GetNullableUnderlyingType();

  /// <summary>Returns all the public and non-public properties declared or inherited by this type, as specified.</summary>
  /// <param name="bindingAttr">This invocation attribute. This must be a bit flag from `System.Reflection.BindingFlags` : `InvokeMethod`, `NonPublic`, and so on.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not implemented for incomplete types.</exception>
  /// <returns>Returns an array of `PropertyInfo` objects representing the public and non-public properties defined on this type if `nonPublic` is used; otherwise, only the public properties are returned.</returns>
  public PropertyInfo[] GetProperties(BindingFlags bindingAttr);

  /// <summary>Invokes the specified member. The method that is to be invoked must be accessible and provide the most specific match with the specified argument list, under the constraints of the specified binder and invocation attributes.</summary>
  /// <param name="name">The name of the member to invoke. This can be a constructor, method, property, or field. A suitable invocation attribute must be specified. Note that it is possible to invoke the default member of a class by passing an empty string as the name of the member.</param>
  /// <param name="invokeAttr">The invocation attribute. This must be a bit flag from `BindingFlags`.</param>
  /// <param name="binder">An object that enables the binding, coercion of argument types, invocation of members, and retrieval of `MemberInfo` objects using reflection. If binder is `null`, the default binder is used. See `System.Reflection.Binder`.</param>
  /// <param name="target">The object on which to invoke the specified member. If the member is static, this parameter is ignored.</param>
  /// <param name="args">An argument list. This is an array of Objects that contains the number, order, and type of the parameters of the member to be invoked. If there are no parameters this should be null.</param>
  /// <param name="modifiers">An array of the same length as `args` with elements that represent the attributes associated with the arguments of the member to be invoked. A parameter has attributes associated with it in the metadata. They are used by various interoperability services. See the metadata specs for more details.</param>
  /// <param name="culture">An instance of `CultureInfo` used to govern the coercion of types. If this is null, the `CultureInfo` for the current thread is used. (Note that this is necessary to, for example, convert a String that represents 1000 to a Double value, since 1000 is represented differently by different cultures.)</param>
  /// <param name="namedParameters">Each parameter in the `namedParameters` array gets the value in the corresponding element in the `args` array. If the length of `args` is greater than the length of `namedParameters`, the remaining argument values are passed in order.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported for incomplete types.</exception>
  /// <returns>Returns the return value of the invoked member.</returns>
  public object InvokeMember(string name, BindingFlags invokeAttr, Binder binder, object target, object[] args, ParameterModifier[] modifiers, CultureInfo culture, string[] namedParameters);

  /// <summary>Gets a value that indicates whether a specified `System.Reflection.TypeInfo` object can be assigned to this object.</summary>
  /// <param name="typeInfo">The object to test.</param>
  /// <returns>`true` if `typeInfo` can be assigned to this object; otherwise, `false`.</returns>
  public bool IsAssignableFrom(TypeInfo typeInfo);

  /// <summary>Gets a value that indicates whether a specified `System.Type` can be assigned to this object.</summary>
  /// <param name="c">The object to test.</param>
  /// <returns>`true` if the `c` parameter and the current type represent the same type, or if the current type is in the inheritance hierarchy of `c`, or if the current type is an interface that `c` supports. `false` if none of these conditions are valid, or if `c` is `null`.</returns>
  public bool IsAssignableFrom(Type c);

  /// <summary>Returns a value that indicates whether the current dynamic type has been created.</summary>
  /// <returns>`true` if the `System.Reflection.Emit.TypeBuilder.CreateType` method has been called; otherwise, `false`.</returns>
  public bool IsCreated();

  /// <summary>Determines whether a custom attribute is applied to the current type.</summary>
  /// <param name="attributeType">The type of attribute to search for. Only attributes that are assignable to this type are returned.</param>
  /// <param name="inherit">Specifies whether to search this member's inheritance chain to find the attributes.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not currently supported for incomplete types. Retrieve the type using `System.Type.GetType` and call `System.Reflection.MemberInfo.IsDefined(System.Type,System.Boolean)` on the returned `System.Type`.</exception>
  /// <exception cref="T:System.ArgumentException">`attributeType` is not defined.</exception>
  /// <exception cref="T:System.ArgumentNullException">`attributeType` is `null`.</exception>
  /// <returns>`true` if one or more instances of `attributeType`, or an attribute derived from `attributeType`, is defined on this type; otherwise, `false`.</returns>
  public bool IsDefined(Type attributeType, bool inherit);

  /// <summary>Determines whether this type is derived from a specified type.</summary>
  /// <param name="c">A `System.Type` that is to be checked.</param>
  /// <returns>Read-only. Returns `true` if this type is the same as the type `c`, or is a subtype of type `c`; otherwise, `false`.</returns>
  public bool IsSubclassOf(Type c);

  /// <summary>Returns a `System.Type` object that represents a one-dimensional array of the current type, with a lower bound of zero.</summary>
  /// <returns>A `System.Type` object representing a one-dimensional array type whose element type is the current type, with a lower bound of zero.</returns>
  public Type MakeArrayType();

  /// <summary>Returns a `System.Type` object that represents an array of the current type, with the specified number of dimensions.</summary>
  /// <param name="rank">The number of dimensions for the array.</param>
  /// <exception cref="T:System.IndexOutOfRangeException">`rank` is not a valid array dimension.</exception>
  /// <returns>A `System.Type` object that represents a one-dimensional array of the current type.</returns>
  public Type MakeArrayType(int rank);

  /// <summary>Returns a `System.Type` object that represents the current type when passed as a `ref` parameter (`ByRef` in Visual Basic).</summary>
  /// <returns>A `System.Type` object that represents the current type when passed as a `ref` parameter (`ByRef` in Visual Basic).</returns>
  public Type MakeByRefType();

  /// <summary>Substitutes the elements of an array of types for the type parameters of the current generic type definition, and returns the resulting constructed type.</summary>
  /// <param name="typeArguments">An array of types to be substituted for the type parameters of the current generic type definition.</param>
  /// <exception cref="T:System.InvalidOperationException">The current type does not represent the definition of a generic type. That is, `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` returns `false`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`typeArguments` is `null`. -or- Any element of `typeArguments` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The `System.Type.Module` property of any element of `typeArguments` is `null`. -or- The `System.Reflection.Module.Assembly` property of the module of any element of `typeArguments` is `null`.</exception>
  /// <returns>A `System.Type` representing the constructed type formed by substituting the elements of `typeArguments` for the type parameters of the current generic type.</returns>
  public Type MakeGenericType(params Type[] typeArguments);

  /// <summary>Returns a `System.Type` object that represents the type of an unmanaged pointer to the current type.</summary>
  /// <returns>A `System.Type` object that represents the type of an unmanaged pointer to the current type.</returns>
  public Type MakePointerType();

  /// <summary>Sets a custom attribute using a specified custom attribute blob.</summary>
  /// <param name="con">The constructor for the custom attribute.</param>
  /// <param name="binaryAttribute">A byte blob representing the attributes.</param>
  /// <exception cref="T:System.ArgumentNullException">`con` or `binaryAttribute` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  public void SetCustomAttribute(ConstructorInfo con, byte[] binaryAttribute);

  /// <summary>Set a custom attribute using a custom attribute builder.</summary>
  /// <param name="customBuilder">An instance of a helper class to define the custom attribute.</param>
  /// <exception cref="T:System.ArgumentNullException">`customBuilder` is `null`.</exception>
  /// <exception cref="T:System.InvalidOperationException">For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  public void SetCustomAttribute(CustomAttributeBuilder customBuilder);

  /// <summary>Sets the base type of the type currently under construction.</summary>
  /// <param name="parent">The new base type.</param>
  /// <exception cref="T:System.InvalidOperationException">The type was previously created using `System.Reflection.Emit.TypeBuilder.CreateType`. -or- `parent` is `null`, and the current instance represents an interface whose attributes do not include `System.Reflection.TypeAttributes.Abstract`. -or- For the current dynamic type, the `System.Reflection.Emit.TypeBuilder.IsGenericType` property is `true`, but the `System.Reflection.Emit.TypeBuilder.IsGenericTypeDefinition` property is `false`.</exception>
  /// <exception cref="T:System.ArgumentException">`parent` is an interface. This exception condition is new in the .NET Framework version 2.0.</exception>
  public void SetParent(Type parent);

  /// <summary>Returns the name of the type excluding the namespace.</summary>
  /// <returns>Read-only. The name of the type excluding the namespace.</returns>
  public string ToString();
}
