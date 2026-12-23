using System;

/// <summary>Represents a delegate, which is a data structure that refers to a static method or to a class instance and an instance method of that class.</summary>
public class Delegate {

  /// <summary>Gets a value that indicates whether the `System.Delegate` has a single invocation target.</summary>
  /// <returns>`true` if the `System.Delegate` has a single invocation target.</returns>
  public bool HasSingleTarget { get; }

  /// <summary>Gets the method represented by the delegate.</summary>
  /// <exception cref="T:System.MemberAccessException">The caller does not have access to the method represented by the delegate (for example, if the method is private).</exception>
  /// <returns>A `System.Reflection.MethodInfo` describing the method represented by the delegate.</returns>
  public MethodInfo Method { get; }

  /// <summary>Gets the class instance on which the current delegate invokes the instance method.</summary>
  /// <returns>The object on which the current delegate invokes the instance method, if the delegate represents an instance method; `null` if the delegate represents a static method.</returns>
  public object Target { get; }

  /// <summary>Creates a shallow copy of the delegate.</summary>
  /// <returns>A shallow copy of the delegate.</returns>
  public object Clone();

  /// <summary>Concatenates the invocation lists of two delegates.</summary>
  /// <param name="a">The delegate whose invocation list comes first.</param>
  /// <param name="b">The delegate whose invocation list comes last.</param>
  /// <exception cref="T:System.ArgumentException">Both `a` and `b` are not `null`, and `a` and `b` are not instances of the same delegate type.</exception>
  /// <returns>A new delegate with an invocation list that concatenates the invocation lists of `a` and `b` in that order. Returns `a` if `b` is `null`, returns `b` if `a` is a null reference, and returns a null reference if both `a` and `b` are null references.</returns>
  public static Delegate Combine(Delegate a, Delegate b);

  /// <summary>Concatenates the invocation lists of an array of delegates.</summary>
  /// <param name="delegates">The array of delegates to combine.</param>
  /// <exception cref="T:System.ArgumentException">Not all the non-null entries in `delegates` are instances of the same delegate type.</exception>
  /// <returns>A new delegate with an invocation list that concatenates the invocation lists of the delegates in the `delegates` array. Returns `null` if `delegates` is `null`, if `delegates` contains zero elements, or if every entry in `delegates` is `null`.</returns>
  public static Delegate Combine(params Delegate[] delegates);

  /// <summary>Concatenates the invocation lists of an span of delegates.</summary>
  /// <param name="delegates">The span of delegates to combine.</param>
  /// <returns>A new delegate with an invocation list that concatenates the invocation lists of the delegates in the `delegates` span. Returns `null` if `delegates` is `null`, if `delegates` contains zero elements, or if every entry in `delegates` is `null`.</returns>
  public static Delegate Combine(ReadOnlySpan<Delegate> delegates);

  /// <summary>Creates a delegate of the specified type that represents the specified static or instance method, with the specified first argument.</summary>
  /// <param name="type">The `System.Type` of delegate to create.</param>
  /// <param name="firstArgument">The object to which the delegate is bound, or `null` to treat `method` as `static` (`Shared` in Visual Basic).</param>
  /// <param name="method">The `System.Reflection.MethodInfo` describing the static or instance method the delegate is to represent.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `method` cannot be bound. -or- `method` is not a `RuntimeMethodInfo`. See Runtime Types in Reflection).</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type that represents the specified static or instance method.</returns>
  public static Delegate CreateDelegate(Type type, object firstArgument, MethodInfo method);

  /// <summary>Creates a delegate of the specified type that represents the specified static or instance method, with the specified first argument and the specified behavior on failure to bind.</summary>
  /// <param name="type">A `System.Type` representing the type of delegate to create.</param>
  /// <param name="firstArgument">An `System.Object` that is the first argument of the method the delegate represents. For instance methods, it must be compatible with the instance type.</param>
  /// <param name="method">The `System.Reflection.MethodInfo` describing the static or instance method the delegate is to represent.</param>
  /// <param name="throwOnBindFailure">`true` to throw an exception if `method` cannot be bound; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `method` cannot be bound, and `throwOnBindFailure` is `true`. -or- `method` is not a `RuntimeMethodInfo`. See Runtime Types in Reflection).</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type that represents the specified static or instance method, or `null` if `throwOnBindFailure` is `false` and the delegate cannot be bound to `method`.</returns>
  public static Delegate CreateDelegate(Type type, object firstArgument, MethodInfo method, bool throwOnBindFailure);

  /// <summary>Creates a delegate of the specified type that represents the specified instance method to invoke on the specified class instance.</summary>
  /// <param name="type">The `System.Type` of delegate to create.</param>
  /// <param name="target">The class instance on which `method` is invoked.</param>
  /// <param name="method">The name of the instance method that the delegate is to represent.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `target` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `method` is not an instance method. -or- `method` cannot be bound, for example because it cannot be found.</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type that represents the specified instance method to invoke on the specified class instance.</returns>
  public static Delegate CreateDelegate(Type type, object target, string method);

  /// <summary>Creates a delegate of the specified type that represents the specified instance method to invoke on the specified class instance with the specified case-sensitivity.</summary>
  /// <param name="type">The `System.Type` of delegate to create.</param>
  /// <param name="target">The class instance on which `method` is invoked.</param>
  /// <param name="method">The name of the instance method that the delegate is to represent.</param>
  /// <param name="ignoreCase">A Boolean indicating whether to ignore the case when comparing the name of the method.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `target` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `method` is not an instance method. -or- `method` cannot be bound, for example because it cannot be found.</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type that represents the specified instance method to invoke on the specified class instance.</returns>
  public static Delegate CreateDelegate(Type type, object target, string method, bool ignoreCase);

  /// <summary>Creates a delegate of the specified type that represents the specified instance method to invoke on the specified class instance, with the specified case-sensitivity and the specified behavior on failure to bind.</summary>
  /// <param name="type">The `System.Type` of delegate to create.</param>
  /// <param name="target">The class instance on which `method` is invoked.</param>
  /// <param name="method">The name of the instance method that the delegate is to represent.</param>
  /// <param name="ignoreCase">A Boolean indicating whether to ignore the case when comparing the name of the method.</param>
  /// <param name="throwOnBindFailure">`true` to throw an exception if `method` cannot be bound; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `target` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `method` is not an instance method. -or- `method` cannot be bound, for example because it cannot be found, and `throwOnBindFailure` is `true`.</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type that represents the specified instance method to invoke on the specified class instance.</returns>
  public static Delegate CreateDelegate(Type type, object target, string method, bool ignoreCase, bool throwOnBindFailure);

  /// <summary>Creates a delegate of the specified type to represent the specified method.</summary>
  /// <param name="type">The `System.Type` of delegate to create.</param>
  /// <param name="method">The `System.Reflection.MethodInfo` describing the static or instance method the delegate is to represent.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `method` cannot be bound. -or- `method` is not a `RuntimeMethodInfo`. See Runtime Types in Reflection).</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type to represent the specified method.</returns>
  public static Delegate CreateDelegate(Type type, MethodInfo method);

  /// <summary>Creates a delegate of the specified type to represent the specified static method, with the specified behavior on failure to bind.</summary>
  /// <param name="type">The `System.Type` of delegate to create.</param>
  /// <param name="method">The `System.Reflection.MethodInfo` describing the static or instance method the delegate is to represent.</param>
  /// <param name="throwOnBindFailure">`true` to throw an exception if `method` cannot be bound; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `method` cannot be bound, and `throwOnBindFailure` is `true`. -or- `method` is not a `RuntimeMethodInfo`. See Runtime Types in Reflection).</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type to represent the specified static method.</returns>
  public static Delegate CreateDelegate(Type type, MethodInfo method, bool throwOnBindFailure);

  /// <summary>Creates a delegate of the specified type that represents the specified static method of the specified class.</summary>
  /// <param name="type">The `System.Type` of delegate to create.</param>
  /// <param name="target">The `System.Type` representing the class that implements `method`.</param>
  /// <param name="method">The name of the static method that the delegate is to represent.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `target` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `target` is not a `RuntimeType`. -or- `target` is an open generic type. That is, its `System.Type.ContainsGenericParameters` property is `true`. -or- `method` is not a `static` method (`Shared` method in Visual Basic).</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type that represents the specified static method of the specified class.</returns>
  public static Delegate CreateDelegate(Type type, Type target, string method);

  /// <summary>Creates a delegate of the specified type that represents the specified static method of the specified class, with the specified case-sensitivity.</summary>
  /// <param name="type">The `System.Type` of delegate to create.</param>
  /// <param name="target">The `System.Type` representing the class that implements `method`.</param>
  /// <param name="method">The name of the static method that the delegate is to represent.</param>
  /// <param name="ignoreCase">A Boolean indicating whether to ignore the case when comparing the name of the method.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `target` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `target` is not a `RuntimeType`. -or- `target` is an open generic type. That is, its `System.Type.ContainsGenericParameters` property is `true`. -or- `method` is not a `static` method (`Shared` method in Visual Basic). -or- `method` cannot be bound, for example because it cannot be found.</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type that represents the specified static method of the specified class.</returns>
  public static Delegate CreateDelegate(Type type, Type target, string method, bool ignoreCase);

  /// <summary>Creates a delegate of the specified type that represents the specified static method of the specified class, with the specified case-sensitivity and the specified behavior on failure to bind.</summary>
  /// <param name="type">The `System.Type` of delegate to create.</param>
  /// <param name="target">The `System.Type` representing the class that implements `method`.</param>
  /// <param name="method">The name of the static method that the delegate is to represent.</param>
  /// <param name="ignoreCase">A Boolean indicating whether to ignore the case when comparing the name of the method.</param>
  /// <param name="throwOnBindFailure">`true` to throw an exception if `method` cannot be bound; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`. -or- `target` is `null`. -or- `method` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`type` does not inherit `System.MulticastDelegate`. -or- `type` is not a `RuntimeType`. See Runtime Types in Reflection). -or- `target` is not a `RuntimeType`. -or- `target` is an open generic type. That is, its `System.Type.ContainsGenericParameters` property is `true`. -or- `method` is not a `static` method (`Shared` method in Visual Basic). -or- `method` cannot be bound, for example because it cannot be found, and `throwOnBindFailure` is `true`.</exception>
  /// <exception cref="T:System.MissingMethodException">The `Invoke` method of `type` is not found.</exception>
  /// <exception cref="T:System.MethodAccessException">The caller does not have the permissions necessary to access `method`.</exception>
  /// <returns>A delegate of the specified type that represents the specified static method of the specified class.</returns>
  public static Delegate CreateDelegate(Type type, Type target, string method, bool ignoreCase, bool throwOnBindFailure);

  /// <summary>Dynamically invokes (late-bound) the method represented by the current delegate.</summary>
  /// <param name="args">An array of objects that are the arguments to pass to the method represented by the current delegate. -or- `null`, if the method represented by the current delegate does not require arguments.</param>
  /// <exception cref="T:System.Reflection.TargetParameterCountException">The `args` array does not have the correct number of arguments.</exception>
  /// <exception cref="T:System.ArgumentException">The elements of the `args` array do not match the signature of the delegate.</exception>
  /// <exception cref="T:System.Reflection.TargetInvocationException">The method represented by the delegate is an instance method and the target object is `null`. -or- One of the encapsulated methods throws an exception.</exception>
  /// <exception cref="T:System.MemberAccessException">The caller does not have access to the method represented by the delegate (for example, if the method is private). -or- The number, order, or type of parameters listed in `args` is invalid.</exception>
  /// <returns>The object returned by the method represented by the delegate.</returns>
  public object DynamicInvoke(params object[] args);

  /// <summary>Gets an enumerator for the invocation targets of this delegate.</summary>
  /// <param name="d">The delegate being enumerated.</param>
  /// <returns>A `System.Delegate.InvocationListEnumerator` that follows the IEnumerable pattern and thus can be used in a C# 'foreach' statement to retrieve the invocation targets of this delegate without allocations. The method returns an empty enumerator for `null` delegate.</returns>
  public static InvocationListEnumerator<TDelegate> EnumerateInvocationList<TDelegate>(TDelegate d);

  /// <summary>Determines whether the specified object and the current delegate are of the same type and share the same targets, methods, and invocation list.</summary>
  /// <param name="obj">The object to compare with the current delegate.</param>
  /// <exception cref="T:System.MemberAccessException">The caller does not have access to the method represented by the delegate (for example, if the method is private).</exception>
  /// <returns>`true` if `obj` and the current delegate have the same targets, methods, and invocation list; otherwise, `false`.</returns>
  public bool Equals(object obj);

  /// <summary>Returns a hash code for the delegate.</summary>
  /// <returns>A hash code for the delegate.</returns>
  public int GetHashCode();

  /// <summary>Returns the invocation list of the delegate.</summary>
  /// <returns>An array of delegates representing the invocation list of the current delegate.</returns>
  public Delegate[] GetInvocationList();

  /// <summary>Not supported.</summary>
  /// <param name="info">Not supported.</param>
  /// <param name="context">Not supported.</param>
  /// <exception cref="T:System.NotSupportedException">This method is not supported.</exception>
  public void GetObjectData(SerializationInfo info, StreamingContext context);

  /// <summary>Removes the last occurrence of the invocation list of a delegate from the invocation list of another delegate.</summary>
  /// <param name="source">The delegate from which to remove the invocation list of `value`.</param>
  /// <param name="value">The delegate that supplies the invocation list to remove from the invocation list of `source`.</param>
  /// <exception cref="T:System.ArgumentException">The delegate types do not match.</exception>
  /// <exception cref="T:System.MemberAccessException">The caller does not have access to the method represented by the delegate (for example, if the method is private).</exception>
  /// <returns>A new delegate with an invocation list formed by taking the invocation list of `source` and removing the last occurrence of the invocation list of `value`, if the invocation list of `value` is found within the invocation list of `source`. Returns `source` if `value` is `null` or if the invocation list of `value` is not found within the invocation list of `source`. Returns a null reference if the invocation list of `value` is equal to the invocation list of `source` or if `source` is a null reference.</returns>
  public static Delegate Remove(Delegate source, Delegate value);

  /// <summary>Removes all occurrences of the invocation list of a delegate from the invocation list of another delegate.</summary>
  /// <param name="source">The delegate from which to remove the invocation list of `value`.</param>
  /// <param name="value">The delegate that supplies the invocation list to remove from the invocation list of `source`.</param>
  /// <exception cref="T:System.ArgumentException">The delegate types do not match.</exception>
  /// <exception cref="T:System.MemberAccessException">The caller does not have access to the method represented by the delegate (for example, if the method is private).</exception>
  /// <returns>A new delegate with an invocation list formed by taking the invocation list of `source` and removing all occurrences of the invocation list of `value`, if the invocation list of `value` is found within the invocation list of `source`. Returns `source` if `value` is `null` or if the invocation list of `value` is not found within the invocation list of `source`. Returns a null reference if the invocation list of `value` is equal to the invocation list of `source`, if `source` contains only a series of invocation lists that are equal to the invocation list of `value`, or if `source` is a null reference.</returns>
  public static Delegate RemoveAll(Delegate source, Delegate value);

  /// <summary>Provides an enumerator for the invocation list of a delegate.</summary>
  public struct InvocationListEnumerator<TDelegate> {

    /// <summary>Implements the IEnumerator pattern.</summary>
    public TDelegate Current { get; }

    /// <summary>Implements IEnumerable.GetEnumerator() to return 'this' as the IEnumerator.</summary>
    /// <returns>An IEnumerator instance that can be used to iterate through the invocation targets of the delegate.</returns>
    public InvocationListEnumerator<TDelegate> GetEnumerator();

    /// <summary>Implements the IEnumerator pattern.</summary>
    /// <returns>`true` if the enumerator was successfully advanced to the next element; otherwise, `false` if the enumerator has passed the end of the collection.</returns>
    public bool MoveNext();
  }
}
