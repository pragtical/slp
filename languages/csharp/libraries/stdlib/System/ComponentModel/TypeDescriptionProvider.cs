using System.ComponentModel;

/// <summary>Provides supplemental metadata to the `System.ComponentModel.TypeDescriptor`.</summary>
public class TypeDescriptionProvider {

  /// <summary>Gets a value that indicates whether the provider uses reflection and requires types to be registered through `System.ComponentModel.TypeDescriptor.RegisterType` to support trimmed applications.</summary>
  public Nullable<bool> RequireRegisteredTypes { get; }

  /// <summary>Registers the type so it can be used by reflection-based providers in trimmed applications.</summary>
  public void RegisterType<T>();

  /// <summary>Creates an object that can substitute for another data type.</summary>
  /// <param name="provider">An optional service provider.</param>
  /// <param name="objectType">The type of object to create. This parameter is never `null`.</param>
  /// <param name="argTypes">An optional array of types that represent the parameter types to be passed to the object's constructor. This array can be `null` or of zero length.</param>
  /// <param name="args">An optional array of parameter values to pass to the object's constructor.</param>
  /// <returns>The substitute `System.Object`.</returns>
  public object CreateInstance(IServiceProvider provider, Type objectType, Type[] argTypes, object[] args);

  /// <summary>Gets a per-object cache, accessed as an `System.Collections.IDictionary` of key/value pairs.</summary>
  /// <param name="instance">The object for which to get the cache.</param>
  /// <returns>An `System.Collections.IDictionary` if the provided object supports caching; otherwise, `null`.</returns>
  public IDictionary GetCache(object instance);

  /// <summary>Gets an extended custom type descriptor for the given object.</summary>
  /// <param name="instance">The object for which to get the extended type descriptor.</param>
  /// <returns>An `System.ComponentModel.ICustomTypeDescriptor` that can provide extended metadata for the object.</returns>
  public ICustomTypeDescriptor GetExtendedTypeDescriptor(object instance);

  /// <summary>Returns an extended custom type descriptor for the given object.</summary>
  /// <param name="instance">The object for which to get the extended type descriptor.</param>
  /// <returns>An `System.ComponentModel.ICustomTypeDescriptor` that can provide extended metadata for the object.</returns>
  public ICustomTypeDescriptor GetExtendedTypeDescriptorFromRegisteredType(object instance);

  /// <summary>Gets the name of the specified component, or `null` if the component has no name.</summary>
  /// <param name="component">The specified component.</param>
  /// <exception cref="T:System.ArgumentNullException">`component` is `null`.</exception>
  /// <returns>The name of the specified component.</returns>
  public string GetFullComponentName(object component);

  /// <summary>Performs normal reflection against the given object.</summary>
  /// <param name="instance">An instance of the type (should not be `null`).</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  /// <returns>The type of reflection for this `instance`.</returns>
  public Type GetReflectionType(object instance);

  /// <summary>Performs normal reflection against a type.</summary>
  /// <param name="objectType">The type of object for which to retrieve the `System.Reflection.IReflect`.</param>
  /// <exception cref="T:System.ArgumentNullException">`objectType` is `null`.</exception>
  /// <returns>The type of reflection for this `objectType`.</returns>
  public Type GetReflectionType(Type objectType);

  /// <summary>Performs normal reflection against the given object with the given type.</summary>
  /// <param name="objectType">The type of object for which to retrieve the `System.Reflection.IReflect`.</param>
  /// <param name="instance">An instance of the type. Can be `null`.</param>
  /// <returns>The type of reflection for this `objectType`.</returns>
  public Type GetReflectionType(Type objectType, object instance);

  /// <summary>Converts a reflection type into a runtime type.</summary>
  /// <param name="reflectionType">The type to convert to its runtime equivalent.</param>
  /// <exception cref="T:System.ArgumentNullException">`reflectionType` is `null`.</exception>
  /// <returns>A `System.Type` that represents the runtime equivalent of `reflectionType`.</returns>
  public Type GetRuntimeType(Type reflectionType);

  /// <summary>Gets a custom type descriptor for the given object.</summary>
  /// <param name="instance">An instance of the type. Can be `null` if no instance was passed to the `System.ComponentModel.TypeDescriptor`.</param>
  /// <exception cref="T:System.ArgumentNullException">`instance` is `null`.</exception>
  /// <returns>An `System.ComponentModel.ICustomTypeDescriptor` that can provide metadata for the type.</returns>
  public ICustomTypeDescriptor GetTypeDescriptor(object instance);

  /// <summary>Gets a custom type descriptor for the given type.</summary>
  /// <param name="objectType">The type of object for which to retrieve the type descriptor.</param>
  /// <returns>An `System.ComponentModel.ICustomTypeDescriptor` that can provide metadata for the type.</returns>
  public ICustomTypeDescriptor GetTypeDescriptor(Type objectType);

  /// <summary>Gets a custom type descriptor for the given type and object.</summary>
  /// <param name="objectType">The type of object for which to retrieve the type descriptor.</param>
  /// <param name="instance">An instance of the type. Can be `null` if no instance was passed to the `System.ComponentModel.TypeDescriptor`.</param>
  /// <returns>An `System.ComponentModel.ICustomTypeDescriptor` that can provide metadata for the type.</returns>
  public ICustomTypeDescriptor GetTypeDescriptor(Type objectType, object instance);

  /// <summary>Returns a custom type descriptor for the given type or object.</summary>
  /// <param name="instance">An instance of the type. Can be `null` if no instance was passed to the `System.ComponentModel.TypeDescriptor`.</param>
  /// <returns>An `System.ComponentModel.ICustomTypeDescriptor` that can provide metadata for the type.</returns>
  public ICustomTypeDescriptor GetTypeDescriptorFromRegisteredType(object instance);

  /// <summary>Returns a custom type descriptor for the given type or object.</summary>
  /// <param name="objectType">The type of object for which to retrieve the type descriptor.</param>
  /// <returns>An `System.ComponentModel.ICustomTypeDescriptor` that can provide metadata for the type.</returns>
  public ICustomTypeDescriptor GetTypeDescriptorFromRegisteredType(Type objectType);

  /// <summary>Returns a custom type descriptor for the given type or object.</summary>
  /// <param name="objectType">The type of object for which to retrieve the type descriptor.</param>
  /// <param name="instance">An instance of the type. Can be `null` if no instance was passed to the `System.ComponentModel.TypeDescriptor`.</param>
  /// <returns>An `System.ComponentModel.ICustomTypeDescriptor` that can provide metadata for the type.</returns>
  public ICustomTypeDescriptor GetTypeDescriptorFromRegisteredType(Type objectType, object instance);

  /// <summary>Determines whether the type was registered with its provider through `System.ComponentModel.TypeDescriptor.RegisterType`.</summary>
  /// <param name="type">The type to check if it was registered.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>`true` if `type` is registered; otherwise, `false`.</returns>
  public bool IsRegisteredType(Type type);

  /// <summary>Gets a value that indicates whether the specified type is compatible with the type description and its chain of type description providers.</summary>
  /// <param name="type">The type to test for compatibility.</param>
  /// <exception cref="T:System.ArgumentNullException">`type` is `null`.</exception>
  /// <returns>`true` if `type` is compatible with the type description and its chain of type description providers; otherwise, `false`.</returns>
  public bool IsSupportedType(Type type);
}
