using System.Reflection;

/// <summary>Discovers the attributes of a class constructor and provides access to constructor metadata.</summary>
public class ConstructorInfo : MethodBase {

  /// <summary>Represents the name of the class constructor method as it is stored in metadata. This name is always ".ctor". This field is read-only.</summary>
  public static string ConstructorName;

  /// <summary>Represents the name of the type constructor method as it is stored in metadata. This name is always ".cctor". This property is read-only.</summary>
  public static string TypeConstructorName;

  /// <summary>Gets a `System.Reflection.MemberTypes` value indicating that this member is a constructor.</summary>
  /// <returns>A `System.Reflection.MemberTypes` value indicating that this member is a constructor.</returns>
  public MemberTypes MemberType { get; }

  /// <summary>Returns a value that indicates whether this instance is equal to a specified object.</summary>
  /// <param name="obj">An object to compare with this instance, or `null`.</param>
  /// <returns>`true` if `obj` equals the type and value of this instance; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Call `GetGenericArguments()` to obtain a `Type[]` value.</summary>
  public Type[] GetGenericArguments();

  /// <summary>Returns the hash code for this instance.</summary>
  /// <returns>A 32-bit signed integer hash code.</returns>
  public int GetHashCode();

  /// <summary>Invokes the constructor reflected by the instance that has the specified parameters, providing default values for the parameters not commonly used.</summary>
  /// <param name="parameters">An array of values that matches the number, order and type (under the constraints of the default binder) of the parameters for this constructor. If this constructor takes no parameters, then use either an array with zero elements or `null`, as in Object[] parameters = new Object[0]. Any object in this array that is not explicitly initialized with a value will contain the default value for that object type. For reference-type elements, this value is `null`. For value-type elements, this value is 0, 0.0, or `false`, depending on the specific element type.</param>
  /// <exception cref="T:System.MemberAccessException">The class is abstract. -or- The constructor is a class initializer.</exception>
  /// <exception cref="T:System.MethodAccessException">The constructor is private or protected, and the caller lacks `System.Security.Permissions.ReflectionPermissionFlag.MemberAccess`. Note: In .NET for Windows Store apps or the Portable Class Library, catch the base class exception, `System.MemberAccessException`, instead.</exception>
  /// <exception cref="T:System.ArgumentException">The `parameters` array does not contain values that match the types accepted by this constructor.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The invoked constructor throws an exception.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">An incorrect number of parameters was passed.</exception>
  /// <exception cref="T:System.NotSupportedException">Creation of `System.TypedReference`, `System.ArgIterator`, and `System.RuntimeArgumentHandle` types is not supported.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the necessary code access permission.</exception>
  /// <returns>An instance of the class associated with the constructor.</returns>
  public object Invoke(object[] parameters);

  /// <summary>When implemented in a derived class, invokes the constructor reflected by this `ConstructorInfo` with the specified arguments, under the constraints of the specified `Binder`.</summary>
  /// <param name="invokeAttr">One of the `BindingFlags` values that specifies the type of binding.</param>
  /// <param name="binder">A `Binder` that defines a set of properties and enables the binding, coercion of argument types, and invocation of members using reflection. If `binder` is `null`, then `Binder.DefaultBinding` is used.</param>
  /// <param name="parameters">An array of type `Object` used to match the number, order and type of the parameters for this constructor, under the constraints of `binder`. If this constructor does not require parameters, pass an array with zero elements, as in Object[] parameters = new Object[0]. Any object in this array that is not explicitly initialized with a value will contain the default value for that object type. For reference-type elements, this value is `null`. For value-type elements, this value is 0, 0.0, or `false`, depending on the specific element type.</param>
  /// <param name="culture">A `System.Globalization.CultureInfo` used to govern the coercion of types. If this is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <exception cref="T:System.ArgumentException">The `parameters` array does not contain values that match the types accepted by this constructor, under the constraints of the `binder`.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The invoked constructor throws an exception.</exception>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">An incorrect number of parameters was passed.</exception>
  /// <exception cref="T:System.NotSupportedException">Creation of `System.TypedReference`, `System.ArgIterator`, and `System.RuntimeArgumentHandle` types is not supported.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the necessary code access permissions.</exception>
  /// <exception cref="T:System.MemberAccessException">The class is abstract. -or- The constructor is a class initializer.</exception>
  /// <exception cref="T:System.MethodAccessException">The constructor is private or protected, and the caller lacks `System.Security.Permissions.ReflectionPermissionFlag.MemberAccess`.</exception>
  /// <returns>An instance of the class associated with the constructor.</returns>
  public object Invoke(BindingFlags invokeAttr, Binder binder, object[] parameters, CultureInfo culture);
}
