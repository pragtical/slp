using System.Reflection;

/// <summary>Contains methods for converting `System.Type` objects.</summary>
public class IntrospectionExtensions {

  /// <summary>Returns the `System.Reflection.TypeInfo` representation of the specified type.</summary>
  /// <param name="type">The type to convert.</param>
  /// <returns>The converted object.</returns>
  public static TypeInfo GetTypeInfo(Type type);
}
