using System;

/// <summary>Represents a runtime handle for a module.</summary>
public struct ModuleHandle {

  /// <summary>Represents an empty module handle.</summary>
  public static ModuleHandle EmptyHandle;

  /// <summary>Gets the metadata stream version.</summary>
  /// <returns>A 32-bit integer representing the metadata stream version. The high-order two bytes represent the major version number, and the low-order two bytes represent the minor version number.</returns>
  public int MDStreamVersion { get; }

  /// <summary>Returns a `System.Boolean` value indicating whether the specified `System.ModuleHandle` structure is equal to the current `System.ModuleHandle`.</summary>
  /// <param name="handle">The `System.ModuleHandle` structure to be compared with the current `System.ModuleHandle`.</param>
  /// <returns>`true` if `handle` is equal to the current `System.ModuleHandle` structure; otherwise `false`.</returns>
  public bool Equals(ModuleHandle handle);

  /// <summary>Returns a `System.Boolean` value indicating whether the specified object is a `System.ModuleHandle` structure, and equal to the current `System.ModuleHandle`.</summary>
  /// <param name="obj">The object to be compared with the current `System.ModuleHandle` structure.</param>
  /// <returns>`true` if `obj` is a `System.ModuleHandle` structure, and is equal to the current `System.ModuleHandle` structure; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer that is the hash code for this instance.</returns>
  public int GetHashCode();

  /// <summary>Returns a runtime handle for the field identified by the specified metadata token.</summary>
  /// <param name="fieldToken">A metadata token that identifies a field in the module.</param>
  /// <returns>A `System.RuntimeFieldHandle` for the field identified by `fieldToken`.</returns>
  public RuntimeFieldHandle GetRuntimeFieldHandleFromMetadataToken(int fieldToken);

  /// <summary>Returns a runtime method handle for the method or constructor identified by the specified metadata token.</summary>
  /// <param name="methodToken">A metadata token that identifies a method or constructor in the module.</param>
  /// <returns>A `System.RuntimeMethodHandle` for the method or constructor identified by `methodToken`.</returns>
  public RuntimeMethodHandle GetRuntimeMethodHandleFromMetadataToken(int methodToken);

  /// <summary>Returns a runtime type handle for the type identified by the specified metadata token.</summary>
  /// <param name="typeToken">A metadata token that identifies a type in the module.</param>
  /// <returns>A `System.RuntimeTypeHandle` for the type identified by `typeToken`.</returns>
  public RuntimeTypeHandle GetRuntimeTypeHandleFromMetadataToken(int typeToken);

  /// <summary>Returns a runtime handle for the field identified by the specified metadata token.</summary>
  /// <param name="fieldToken">A metadata token that identifies a field in the module.</param>
  /// <exception cref="T:System.BadImageFormatException">`fieldToken` is not a valid token in the scope of the current module. -or- `fieldToken` is not a token for a field in the scope of the current module. -or- `fieldToken` identifies a field whose parent `TypeSpec` has a signature containing element type `var` or `mvar`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method is called on an empty field handle.</exception>
  /// <returns>A `System.RuntimeFieldHandle` for the field identified by `fieldToken`.</returns>
  public RuntimeFieldHandle ResolveFieldHandle(int fieldToken);

  /// <summary>Returns a runtime field handle for the field identified by the specified metadata token, specifying the generic type arguments of the type and method where the token is in scope.</summary>
  /// <param name="fieldToken">A metadata token that identifies a field in the module.</param>
  /// <param name="typeInstantiationContext">An array of `System.RuntimeTypeHandle` structures representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="methodInstantiationContext">An array of `System.RuntimeTypeHandle` structures representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.BadImageFormatException">`fieldToken` is not a valid token in the scope of the current module. -or- `fieldToken` is not a token for a field in the scope of the current module. -or- `fieldToken` identifies a field whose parent `TypeSpec` has a signature containing element type `var` or `mvar`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method is called on an empty field handle.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`fieldToken` is not a valid token.</exception>
  /// <returns>A `System.RuntimeFieldHandle` for the field identified by `fieldToken`.</returns>
  public RuntimeFieldHandle ResolveFieldHandle(int fieldToken, RuntimeTypeHandle[] typeInstantiationContext, RuntimeTypeHandle[] methodInstantiationContext);

  /// <summary>Returns a runtime method handle for the method or constructor identified by the specified metadata token.</summary>
  /// <param name="methodToken">A metadata token that identifies a method or constructor in the module.</param>
  /// <exception cref="T:System.BadImageFormatException">`methodToken` is not a valid metadata token for a method in the current module. -or- `methodToken` is not a token for a method or constructor in the scope of the current module. -or- `methodToken` is a `MethodSpec` whose signature contains element type `var` or `mvar`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method is called on an empty method handle.</exception>
  /// <returns>A `System.RuntimeMethodHandle` for the method or constructor identified by `methodToken`.</returns>
  public RuntimeMethodHandle ResolveMethodHandle(int methodToken);

  /// <summary>Returns a runtime method handle for the method or constructor identified by the specified metadata token, specifying the generic type arguments of the type and method where the token is in scope.</summary>
  /// <param name="methodToken">A metadata token that identifies a method or constructor in the module.</param>
  /// <param name="typeInstantiationContext">An array of `System.RuntimeTypeHandle` structures representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="methodInstantiationContext">An array of `System.RuntimeTypeHandle` structures representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.BadImageFormatException">`methodToken` is not a valid metadata token for a method in the current module. -or- `methodToken` is not a token for a method or constructor in the scope of the current module. -or- `methodToken` is a `MethodSpec` whose signature contains element type `var` or `mvar`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method is called on an empty method handle.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`methodToken` is not a valid token.</exception>
  /// <returns>A `System.RuntimeMethodHandle` for the method or constructor identified by `methodToken`.</returns>
  public RuntimeMethodHandle ResolveMethodHandle(int methodToken, RuntimeTypeHandle[] typeInstantiationContext, RuntimeTypeHandle[] methodInstantiationContext);

  /// <summary>Returns a runtime type handle for the type identified by the specified metadata token.</summary>
  /// <param name="typeToken">A metadata token that identifies a type in the module.</param>
  /// <exception cref="T:System.BadImageFormatException">`typeToken` is not a valid metadata token for a type in the current module. -or- `typeToken` is not a token for a type in the scope of the current module. -or- `typeToken` is a `TypeSpec` whose signature contains element type `var` or `mvar`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method is called on an empty type handle.</exception>
  /// <returns>A `System.RuntimeTypeHandle` for the type identified by `typeToken`.</returns>
  public RuntimeTypeHandle ResolveTypeHandle(int typeToken);

  /// <summary>Returns a runtime type handle for the type identified by the specified metadata token, specifying the generic type arguments of the type and method where the token is in scope.</summary>
  /// <param name="typeToken">A metadata token that identifies a type in the module.</param>
  /// <param name="typeInstantiationContext">An array of `System.RuntimeTypeHandle` structures representing the generic type arguments of the type where the token is in scope, or `null` if that type is not generic.</param>
  /// <param name="methodInstantiationContext">An array of `System.RuntimeTypeHandle` structures objects representing the generic type arguments of the method where the token is in scope, or `null` if that method is not generic.</param>
  /// <exception cref="T:System.BadImageFormatException">`typeToken` is not a valid metadata token for a type in the current module. -or- `typeToken` is not a token for a type in the scope of the current module. -or- `typeToken` is a `TypeSpec` whose signature contains element type `var` or `mvar`.</exception>
  /// <exception cref="T:System.InvalidOperationException">The method is called on an empty type handle.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`typeToken` is not a valid token.</exception>
  /// <returns>A `System.RuntimeTypeHandle` for the type identified by `typeToken`.</returns>
  public RuntimeTypeHandle ResolveTypeHandle(int typeToken, RuntimeTypeHandle[] typeInstantiationContext, RuntimeTypeHandle[] methodInstantiationContext);
}
