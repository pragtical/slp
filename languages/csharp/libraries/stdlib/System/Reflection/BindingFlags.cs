using System.Reflection;

/// <summary>Specifies flags that control binding and the way in which the search for members and types is conducted by reflection.</summary>
public enum BindingFlags {

  /// <summary>Specifies that no binding flags are defined.</summary>
  Default,

  /// <summary>Specifies that the case of the member name should not be considered when binding.</summary>
  IgnoreCase,

  /// <summary>Specifies that only members declared at the level of the supplied type's hierarchy should be considered. Inherited members are not considered.</summary>
  DeclaredOnly,

  /// <summary>Specifies that instance members are to be included in the search.</summary>
  Instance,

  /// <summary>Specifies that static members are to be included in the search.</summary>
  Static,

  /// <summary>Specifies that public members are to be included in the search.</summary>
  Public,

  /// <summary>Specifies that non-public members are to be included in the search.</summary>
  NonPublic,

  /// <summary>Specifies that public and protected static members up the hierarchy should be returned. Private static members in inherited classes are not returned. Static members include fields, methods, events, and properties. Nested types are not returned.</summary>
  FlattenHierarchy,

  /// <summary>Specifies that a method is to be invoked. This must not be a constructor or a type initializer. This flag is passed to an `InvokeMember` method to invoke a method.</summary>
  InvokeMethod,

  /// <summary>Specifies that reflection should create an instance of the specified type. Calls the constructor that matches the given arguments. The supplied member name is ignored. If the type of lookup is not specified, (Instance | Public) will apply. It is not possible to call a type initializer. This flag is passed to an `InvokeMember` method to invoke a constructor.</summary>
  CreateInstance,

  /// <summary>Specifies that the value of the specified field should be returned. This flag is passed to an `InvokeMember` method to get a field value.</summary>
  GetField,

  /// <summary>Specifies that the value of the specified field should be set. This flag is passed to an `InvokeMember` method to set a field value.</summary>
  SetField,

  /// <summary>Specifies that the value of the specified property should be returned. This flag is passed to an `InvokeMember` method to invoke a property getter.</summary>
  GetProperty,

  /// <summary>Specifies that the value of the specified property should be set. For COM properties, specifying this binding flag is equivalent to specifying `PutDispProperty` and `PutRefDispProperty`. This flag is passed to an `InvokeMember` method to invoke a property setter.</summary>
  SetProperty,

  /// <summary>Specifies that the `PROPPUT` member on a COM object should be invoked. `PROPPUT` specifies a property-setting function that uses a value. Use `PutDispProperty` if a property has both `PROPPUT` and `PROPPUTREF` and you need to distinguish which one is called.</summary>
  PutDispProperty,

  /// <summary>Specifies that the `PROPPUTREF` member on a COM object should be invoked. `PROPPUTREF` specifies a property-setting function that uses a reference instead of a value. Use `PutRefDispProperty` if a property has both `PROPPUT` and `PROPPUTREF` and you need to distinguish which one is called.</summary>
  PutRefDispProperty,

  /// <summary>Specifies that types of the supplied arguments must exactly match the types of the corresponding formal parameters. Reflection throws an exception if the caller supplies a non-null `Binder` object, since that implies that the caller is supplying `BindToXXX` implementations that will pick the appropriate method. The default binder ignores this flag, while custom binders can implement the semantics of this flag.</summary>
  ExactBinding,

  /// <summary>Not implemented.</summary>
  SuppressChangeType,

  /// <summary>Returns the set of members whose parameter count matches the number of supplied arguments. This binding flag is used for methods with parameters that have default values and methods with variable arguments (varargs). This flag should only be used with `System.Type.InvokeMember(System.String,System.Reflection.BindingFlags,System.Reflection.Binder,System.Object,System.Object[],System.Reflection.ParameterModifier[],System.Globalization.CultureInfo,System.String[])`.````Parameters with default values are used only in calls where trailing arguments are omitted. They must be the last arguments.</summary>
  OptionalParamBinding,

  /// <summary>Used in COM interop to specify that the return value of the member can be ignored.</summary>
  IgnoreReturn,

  /// <summary>Specifies that exceptions should not be wrapped in a `stem.Reflection.TargetInvocationException`.</summary>
  DoNotWrapExceptions,
}
