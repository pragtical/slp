using System.Runtime.InteropServices;

/// <summary>Interface used to participate in a type cast failure.</summary>
public interface IDynamicInterfaceCastable {

  /// <summary>Called when an implementing class instance is cast to an interface type that is not contained in the class's metadata.</summary>
  /// <param name="interfaceType">The interface type.</param>
  /// <param name="throwIfNotImplemented">Indicates if the function should throw an exception instead of returning `false`.</param>
  /// <returns>`true` if this object can be cast to the given interface; otherwise, `false`.</returns>
  public bool IsInterfaceImplemented(RuntimeTypeHandle interfaceType, bool throwIfNotImplemented);

  /// <summary>Called during interface dispatch when the given interface type cannot be found in the class's metadata.</summary>
  /// <param name="interfaceType">The interface type.</param>
  /// <exception cref="T:System.InvalidOperationException">The returned type is not an interface type, or it was not marked with the `System.Runtime.InteropServices.DynamicInterfaceCastableImplementationAttribute`.</exception>
  /// <returns>The type that should be used to dispatch for `interfaceType` on the current object.</returns>
  public RuntimeTypeHandle GetInterfaceImplementation(RuntimeTypeHandle interfaceType);
}
