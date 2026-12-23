using System.Reflection.Metadata;

/// <summary>Use `TypeName` from `System.Reflection.Metadata.TypeName`.</summary>
public class TypeName {

  /// <summary>Returns assembly name that contains this type, or `null` if this `System.Reflection.Metadata.TypeName` was not created from a fully qualified name.</summary>
  public AssemblyNameInfo AssemblyName { get; }

  /// <summary>Gets the assembly-qualified name of the type; for example, "System.Int32, mscorlib, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089".</summary>
  public string AssemblyQualifiedName { get; }

  /// <summary>If this type is a nested type (see `System.Reflection.Metadata.TypeName.IsNested`), gets the declaring type. If this type is not a nested type, throws.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type is not a nested type.</exception>
  public TypeName DeclaringType { get; }

  /// <summary>Gets the full name of this type, including namespace, but without the assembly name; for example, "System.Int32". Nested types are represented with a '+'; for example, "MyNamespace.MyType+NestedType".</summary>
  public string FullName { get; }

  /// <summary>Gets a value that indicates whether this type represents any kind of array, regardless of the array's rank or its bounds.</summary>
  public bool IsArray { get; }

  /// <summary>Gets a value that indicates whether this is a managed pointer type (for example, "ref int"). Managed pointer types are sometimes called byref types (`System.Type.IsByRef`).</summary>
  public bool IsByRef { get; }

  /// <summary>Gets a value that indicates whether this type represents a constructed generic type (for example, "List&lt;int&gt;").</summary>
  public bool IsConstructedGenericType { get; }

  /// <summary>Gets a value that indicates whether this is a nested type (for example, "Namespace.Declaring+Nested"). For nested types `System.Reflection.Metadata.TypeName.DeclaringType` returns their declaring type.</summary>
  public bool IsNested { get; }

  /// <summary>Gets a value that indicates whether this type represents an unmanaged pointer (for example, "int*" or "void*"). Unmanaged pointer types are often just called pointers (`System.Type.IsPointer`).</summary>
  public bool IsPointer { get; }

  /// <summary>Gets a value that indicates whether this is a "plain" type; that is, not an array, not a pointer, not a reference, and not a constructed generic type. Examples of elemental types are "System.Int32", "System.Uri", and "YourNamespace.YourClass".</summary>
  public bool IsSimple { get; }

  /// <summary>Gets a value that indicates whether this type represents a single-dimensional, zero-indexed array (for example, "int[]").</summary>
  public bool IsSZArray { get; }

  /// <summary>Gets a value that indicates whether this type represents a variable-bound array; that is, an array of rank greater than 1 (for example, "int[,]") or a single-dimensional array that isn't necessarily zero-indexed.</summary>
  public bool IsVariableBoundArrayType { get; }

  /// <summary>Gets the name of this type, without the namespace and the assembly name; for example, "Int32". Nested types are represented without a '+'; for example, "MyNamespace.MyType+NestedType" is just "NestedType".</summary>
  public string Name { get; }

  /// <summary>Gets the namespace of this type, for example, "System".</summary>
  /// <exception cref="T:System.InvalidOperationException">This instance is a nested type.</exception>
  public string Namespace { get; }

  /// <summary>Gets the number of dimensions in an array.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type is not an array.</exception>
  /// <returns>An integer that contains the number of dimensions in the current type.</returns>
  public int GetArrayRank();

  /// <summary>Gets the TypeName of the object encompassed or referred to by the current array, pointer, or reference type.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type is not an array, pointer or reference.</exception>
  public TypeName GetElementType();

  /// <summary>If this `System.Reflection.Metadata.TypeName` represents a constructed generic type, returns an array of all the generic arguments. Otherwise it returns an empty array.</summary>
  public ImmutableArray<TypeName> GetGenericArguments();

  /// <summary>Returns a TypeName object that represents a generic type name definition from which the current generic type name can be constructed.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current type is not a generic type.</exception>
  public TypeName GetGenericTypeDefinition();

  /// <summary>Gets the total number of `System.Reflection.Metadata.TypeName` instances that are used to describe this instance, including any generic arguments or underlying types.</summary>
  /// <exception cref="T:System.OverflowException">The total number of `System.Reflection.Metadata.TypeName` instances that are used to describe this instance exceed `System.Int32.MaxValue`.</exception>
  public int GetNodeCount();

  /// <summary>Creates a `System.Reflection.Metadata.TypeName` object representing an array of the current type, with the specified number of dimensions.</summary>
  /// <param name="rank">The number of dimensions for the array. This number must be more than zero and less than or equal to 32.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`rank` is invalid, for example, 0 or negative.</exception>
  /// <returns>A `System.Reflection.Metadata.TypeName` object representing an array of the current type, with the specified number of dimensions.</returns>
  public TypeName MakeArrayTypeName(int rank);

  /// <summary>Creates a `System.Reflection.Metadata.TypeName` object that represents a managed reference to the current type.</summary>
  /// <returns>A `System.Reflection.Metadata.TypeName` object that represents a managed reference to the current type.</returns>
  public TypeName MakeByRefTypeName();

  /// <summary>Creates a new constructed generic type name.</summary>
  /// <param name="typeArguments">An array of type names to be used as generic arguments of the current simple type name.</param>
  /// <exception cref="T:System.InvalidOperationException">The current type name is not simple.</exception>
  /// <returns>A `System.Reflection.Metadata.TypeName` representing the constructed type name formed by using the elements of `typeArguments` for the generic arguments of the current simple type name.</returns>
  public TypeName MakeGenericTypeName(ImmutableArray<TypeName> typeArguments);

  /// <summary>Creates a `System.Reflection.Metadata.TypeName` object that represents a pointer to the current type.</summary>
  /// <returns>A `System.Reflection.Metadata.TypeName` object that represents a pointer to the current type.</returns>
  public TypeName MakePointerTypeName();

  /// <summary>Creates a `System.Reflection.Metadata.TypeName` object representing a one-dimensional array of the current type, with a lower bound of zero.</summary>
  /// <returns>A `System.Reflection.Metadata.TypeName` object representing a one-dimensional array of the current type, with a lower bound of zero.</returns>
  public TypeName MakeSZArrayTypeName();

  /// <summary>Parses a span of characters into a type name.</summary>
  /// <param name="typeName">A span containing the characters representing the type name to parse.</param>
  /// <param name="options">An object that describes optional `System.Reflection.Metadata.TypeNameParseOptions` parameters to use.</param>
  /// <exception cref="T:System.ArgumentException">Provided type name was invalid.</exception>
  /// <exception cref="T:System.InvalidOperationException">Parsing has exceeded the limit set by `System.Reflection.Metadata.TypeNameParseOptions.MaxNodes`.</exception>
  /// <returns>Parsed type name.</returns>
  public static TypeName Parse(ReadOnlySpan<char> typeName, TypeNameParseOptions options = default);

  /// <summary>Tries to parse a span of characters into a type name.</summary>
  /// <param name="typeName">A span containing the characters representing the type name to parse.</param>
  /// <param name="result">Contains the result when parsing succeeds.</param>
  /// <param name="options">An object that describes optional `System.Reflection.Metadata.TypeNameParseOptions` parameters to use.</param>
  /// <returns>`true` if type name was converted successfully, otherwise, `false`.</returns>
  public static bool TryParse(ReadOnlySpan<char> typeName, out TypeName result, TypeNameParseOptions options = default);

  /// <summary>Converts any escaped characters in the input type name or namespace.</summary>
  /// <param name="name">The input string containing the name to convert.</param>
  /// <returns>A string of characters with any escaped characters converted to their unescaped form.</returns>
  public static string Unescape(string name);

  /// <summary>Creates a new `System.Reflection.Metadata.TypeName` object that represents the current simple name with the provided assembly name.</summary>
  /// <param name="assemblyName">The assembly name.</param>
  /// <exception cref="T:System.InvalidOperationException">The current type name is not simple.</exception>
  /// <returns>The created simple name.</returns>
  public TypeName WithAssemblyName(AssemblyNameInfo assemblyName);
}
