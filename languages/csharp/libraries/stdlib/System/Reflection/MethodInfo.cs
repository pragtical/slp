using System.Reflection;

/// <summary>Discovers the attributes of a method and provides access to method metadata.</summary>
public class MethodInfo : MethodBase {

  /// <summary>Gets a `System.Reflection.MemberTypes` value indicating that this member is a method.</summary>
  /// <returns>A `System.Reflection.MemberTypes` value indicating that this member is a method.</returns>
  public MemberTypes MemberType { get; }

  /// <summary>Gets a `System.Reflection.ParameterInfo` object that contains information about the return type of the method, such as whether the return type has custom modifiers.</summary>
  /// <exception cref="T:System.NotImplementedException">This method is not implemented.</exception>
  /// <returns>A `System.Reflection.ParameterInfo` object that contains information about the return type.</returns>
  public ParameterInfo ReturnParameter { get; }

  /// <summary>Gets the return type of this method.</summary>
  /// <returns>The return type of this method.</returns>
  public Type ReturnType { get; }

  /// <summary>Gets the custom attributes for the return type.</summary>
  /// <returns>An `ICustomAttributeProvider` object representing the custom attributes for the return type.</returns>
  public ICustomAttributeProvider ReturnTypeCustomAttributes { get; }

  /// <summary>Creates a delegate of the specified type from this method.</summary>
  /// <param name="delegateType">The type of the delegate to create.</param>
  /// <returns>The delegate for this method.</returns>
  public Delegate CreateDelegate(Type delegateType);

  /// <summary>Creates a delegate of the specified type with the specified target from this method.</summary>
  /// <param name="delegateType">The type of the delegate to create.</param>
  /// <param name="target">The object targeted by the delegate.</param>
  /// <returns>The delegate for this method.</returns>
  public Delegate CreateDelegate(Type delegateType, object target);

  /// <summary>Creates a delegate of type `T` from this method.</summary>
  /// <returns>The delegate for this method.</returns>
  public T CreateDelegate<T>();

  /// <summary>Creates a delegate of type `T` with the specified target from this method.</summary>
  /// <param name="target">The object targeted by the delegate.</param>
  /// <returns>The delegate for this method.</returns>
  public T CreateDelegate<T>(object target);

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>When overridden in a derived class, returns the `System.Reflection.MethodInfo` object for the method on the direct or indirect base class in which the method represented by this instance was first declared.</summary>
  /// <returns>A `System.Reflection.MethodInfo` object for the first implementation of this method.</returns>
  public MethodInfo GetBaseDefinition();

  /// <summary>Returns an array of `System.Type` objects that represent the type arguments of a generic method or the type parameters of a generic method definition.</summary>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>An array of `System.Type` objects that represent the type arguments of a generic method or the type parameters of a generic method definition. Returns an empty array if the current method is not a generic method.</returns>
  public Type[] GetGenericArguments();

  /// <summary>Returns a `System.Reflection.MethodInfo` object that represents a generic method definition from which the current method can be constructed.</summary>
  /// <exception cref="T:System.InvalidOperationException">The current method is not a generic method. That is, `System.Reflection.MethodBase.IsGenericMethod` returns `false`.</exception>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>A `System.Reflection.MethodInfo` object representing a generic method definition from which the current method can be constructed.</returns>
  public MethodInfo GetGenericMethodDefinition();

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Substitutes the elements of an array of types for the type parameters of the current generic method definition, and returns a `System.Reflection.MethodInfo` object representing the resulting constructed method.</summary>
  /// <param name="typeArguments">An array of types to be substituted for the type parameters of the current generic method definition.</param>
  /// <exception cref="T:System.InvalidOperationException">The current `System.Reflection.MethodInfo` does not represent a generic method definition. That is, `System.Reflection.MethodBase.IsGenericMethodDefinition` returns `false`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`typeArguments` is `null`. -or- Any element of `typeArguments` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">The number of elements in `typeArguments` is not the same as the number of type parameters of the current generic method definition. -or- An element of `typeArguments` does not satisfy the constraints specified for the corresponding type parameter of the current generic method definition.</exception>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  /// <returns>A `System.Reflection.MethodInfo` object that represents the constructed method formed by substituting the elements of `typeArguments` for the type parameters of the current generic method definition.</returns>
  public MethodInfo MakeGenericMethod(params Type[] typeArguments);
}
