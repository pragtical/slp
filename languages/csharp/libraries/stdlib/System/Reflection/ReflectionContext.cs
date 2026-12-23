using System.Reflection;

/// <summary>Represents a context that can provide reflection objects.</summary>
public class ReflectionContext {

  /// <summary>Gets the representation of the type of the specified object in this reflection context.</summary>
  /// <param name="value">The object to represent.</param>
  /// <returns>An object that represents the type of the specified object.</returns>
  public TypeInfo GetTypeForObject(object value);

  /// <summary>Gets the representation, in this reflection context, of an assembly that is represented by an object from another reflection context.</summary>
  /// <param name="assembly">The external representation of the assembly to represent in this context.</param>
  /// <returns>The representation of the assembly in this reflection context.</returns>
  public Assembly MapAssembly(Assembly assembly);

  /// <summary>Gets the representation, in this reflection context, of a type represented by an object from another reflection context.</summary>
  /// <param name="type">The external representation of the type to represent in this context.</param>
  /// <returns>The representation of the type in this reflection context.</returns>
  public TypeInfo MapType(TypeInfo type);
}
