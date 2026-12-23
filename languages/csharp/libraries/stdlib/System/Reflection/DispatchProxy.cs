using System.Reflection;

/// <summary>Provides a mechanism for instantiating proxy objects and handling their method dispatch.</summary>
public class DispatchProxy {

  /// <summary>Creates an object instance that derives from class `proxyType` and implements interface `interfaceType`.</summary>
  /// <param name="interfaceType">The interface the proxy should implement.</param>
  /// <param name="proxyType">The base class to use for the proxy class.</param>
  /// <returns>An object instance that implements `interfaceType`.</returns>
  /// <exception cref="T:System.ArgumentNullException">`interfaceType` or `proxyType` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`interfaceType` is not an interface type. -or- `proxyType` is sealed or abstract, or does not inherit from the `System.Reflection.DispatchProxy` type or does not have a parameterless constructor.</exception>
  public static object Create(Type interfaceType, Type proxyType);

  /// <summary>Creates an object instance that derives from class `TProxy` and implements interface `T`.</summary>
  /// <returns>An object instance that implements `T`.</returns>
  /// <exception cref="T:System.ArgumentException">`T` is not an interface type, or `TProxy` is sealed or abstract or does not have a parameterless constructor.</exception>
  public static T Create<T,TProxy>();
}
