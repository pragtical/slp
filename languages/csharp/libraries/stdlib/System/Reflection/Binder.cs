using System.Reflection;

/// <summary>Selects a member from a list of candidates, and performs type conversion from actual argument type to formal argument type.</summary>
public class Binder {

  /// <summary>Selects a field from the given set of fields, based on the specified criteria.</summary>
  /// <param name="bindingAttr">A bitwise combination of `System.Reflection.BindingFlags` values.</param>
  /// <param name="match">The set of fields that are candidates for matching. For example, when a `System.Reflection.Binder` object is used by `erload:System.Type.InvokeMember`, this parameter specifies the set of fields that reflection has determined to be possible matches, typically because they have the correct member name. The default implementation provided by `System.Type.DefaultBinder` changes the order of this array.</param>
  /// <param name="value">The field value used to locate a matching field.</param>
  /// <param name="culture">An instance of `System.Globalization.CultureInfo` that is used to control the coercion of data types, in binder implementations that coerce types. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">For the default binder, `bindingAttr` includes `System.Reflection.BindingFlags.SetField`, and `match` contains multiple fields that are equally good matches for `value`. For example, `value` contains a `MyClass` object that implements the `IMyClass` interface, and `match` contains a field of type `MyClass` and a field of type `IMyClass`.</exception>
  /// <exception cref="T:System.MissingFieldException">For the default binder, `bindingAttr` includes `System.Reflection.BindingFlags.SetField`, and `match` contains no fields that can accept `value`.</exception>
  /// <exception cref="T:System.NullReferenceException">For the default binder, `bindingAttr` includes `System.Reflection.BindingFlags.SetField`, and `match` is `null` or an empty array. -or- `bindingAttr` includes `System.Reflection.BindingFlags.SetField`, and `value` is `null`.</exception>
  /// <returns>The matching field.</returns>
  public FieldInfo BindToField(BindingFlags bindingAttr, FieldInfo[] match, object value, CultureInfo culture);

  /// <summary>Selects a method to invoke from the given set of methods, based on the supplied arguments.</summary>
  /// <param name="bindingAttr">A bitwise combination of `System.Reflection.BindingFlags` values.</param>
  /// <param name="match">The set of methods that are candidates for matching. For example, when a `System.Reflection.Binder` object is used by `erload:System.Type.InvokeMember`, this parameter specifies the set of methods that reflection has determined to be possible matches, typically because they have the correct member name. The default implementation provided by `System.Type.DefaultBinder` changes the order of this array.</param>
  /// <param name="args">The arguments that are passed in. The binder can change the order of the arguments in this array; for example, the default binder changes the order of arguments if the `names` parameter is used to specify an order other than positional order. If a binder implementation coerces argument types, the types and values of the arguments can be changed as well.</param>
  /// <param name="modifiers">An array of parameter modifiers that enable binding to work with parameter signatures in which the types have been modified. The default binder implementation does not use this parameter.</param>
  /// <param name="culture">An instance of `System.Globalization.CultureInfo` that is used to control the coercion of data types, in binder implementations that coerce types. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <param name="names">The parameter names, if parameter names are to be considered when matching, or `null` if arguments are to be treated as purely positional. For example, parameter names must be used if arguments are not supplied in positional order.</param>
  /// <param name="state">After the method returns, `state` contains a binder-provided object that keeps track of argument reordering. The binder creates this object, and the binder is the sole consumer of this object. If `state` is not `null` when `BindToMethod` returns, you must pass `state` to the `System.Reflection.Binder.ReorderArgumentArray(System.Object[]@,System.Object)` method if you want to restore `args` to its original order, for example, so that you can retrieve the values of `ref` parameters (`ByRef` parameters in Visual Basic).</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">For the default binder, `match` contains multiple methods that are equally good matches for `args`. For example, `args` contains a `MyClass` object that implements the `IMyClass` interface, and `match` contains a method that takes `MyClass` and a method that takes `IMyClass`.</exception>
  /// <exception cref="T:System.MissingMethodException">For the default binder, `match` contains no methods that can accept the arguments supplied in `args`.</exception>
  /// <exception cref="T:System.ArgumentException">For the default binder, `match` is `null` or an empty array.</exception>
  /// <returns>The matching method.</returns>
  public MethodBase BindToMethod(BindingFlags bindingAttr, MethodBase[] match, ref object[] args, ParameterModifier[] modifiers, CultureInfo culture, string[] names, out object state);

  /// <summary>Changes the type of the given `Object` to the given `Type`.</summary>
  /// <param name="value">The object to change into a new `Type`.</param>
  /// <param name="type">The new `Type` that `value` will become.</param>
  /// <param name="culture">An instance of `System.Globalization.CultureInfo` that is used to control the coercion of data types. If `culture` is `null`, the `System.Globalization.CultureInfo` for the current thread is used.</param>
  /// <returns>An object that contains the given value as the new type.</returns>
  public object ChangeType(object value, Type type, CultureInfo culture);

  /// <summary>Upon returning from `System.Reflection.Binder.BindToMethod(System.Reflection.BindingFlags,System.Reflection.MethodBase[],System.Object[]@,System.Reflection.ParameterModifier[],System.Globalization.CultureInfo,System.String[],System.Object@)`, restores the `args` argument to what it was when it came from `BindToMethod`.</summary>
  /// <param name="args">The actual arguments that are passed in. Both the types and values of the arguments can be changed.</param>
  /// <param name="state">A binder-provided object that keeps track of argument reordering.</param>
  public void ReorderArgumentArray(ref object[] args, object state);

  /// <summary>Selects a method from the given set of methods, based on the argument type.</summary>
  /// <param name="bindingAttr">A bitwise combination of `System.Reflection.BindingFlags` values.</param>
  /// <param name="match">The set of methods that are candidates for matching. For example, when a `System.Reflection.Binder` object is used by `erload:System.Type.InvokeMember`, this parameter specifies the set of methods that reflection has determined to be possible matches, typically because they have the correct member name. The default implementation provided by `System.Type.DefaultBinder` changes the order of this array.</param>
  /// <param name="types">The parameter types used to locate a matching method.</param>
  /// <param name="modifiers">An array of parameter modifiers that enable binding to work with parameter signatures in which the types have been modified.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">For the default binder, `match` contains multiple methods that are equally good matches for the parameter types described by `types`. For example, the array in `types` contains a `System.Type` object for `MyClass` and the array in `match` contains a method that takes a base class of `MyClass` and a method that takes an interface that `MyClass` implements.</exception>
  /// <exception cref="T:System.ArgumentException">For the default binder, `match` is `null` or an empty array. -or- An element of `types` derives from `System.Type`, but is not of type `RuntimeType`.</exception>
  /// <returns>The matching method, if found; otherwise, `null`.</returns>
  public MethodBase SelectMethod(BindingFlags bindingAttr, MethodBase[] match, Type[] types, ParameterModifier[] modifiers);

  /// <summary>Selects a property from the given set of properties, based on the specified criteria.</summary>
  /// <param name="bindingAttr">A bitwise combination of `System.Reflection.BindingFlags` values.</param>
  /// <param name="match">The set of properties that are candidates for matching. For example, when a `System.Reflection.Binder` object is used by `erload:System.Type.InvokeMember`, this parameter specifies the set of properties that reflection has determined to be possible matches, typically because they have the correct member name. The default implementation provided by `System.Type.DefaultBinder` changes the order of this array.</param>
  /// <param name="returnType">The return value the matching property must have.</param>
  /// <param name="indexes">The index types of the property being searched for. Used for index properties such as the indexer for a class.</param>
  /// <param name="modifiers">An array of parameter modifiers that enable binding to work with parameter signatures in which the types have been modified.</param>
  /// <exception cref="T:System.Reflection.AmbiguousMatchException">For the default binder, `match` contains multiple properties that are equally good matches for `returnType` and `indexes`.</exception>
  /// <exception cref="T:System.ArgumentException">For the default binder, `match` is `null` or an empty array.</exception>
  /// <returns>The matching property.</returns>
  public PropertyInfo SelectProperty(BindingFlags bindingAttr, PropertyInfo[] match, Type returnType, Type[] indexes, ParameterModifier[] modifiers);
}
