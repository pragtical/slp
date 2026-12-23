using System.ComponentModel.Design;

/// <summary>Provides a type description provider for a specified type.</summary>
public class TypeDescriptionProviderService {

  /// <summary>Gets a type description provider for the specified object.</summary>
  /// <param name="instance">The object to get a type description provider for.</param>
  /// <returns>A `System.ComponentModel.TypeDescriptionProvider` that corresponds with `instance`.</returns>
  public TypeDescriptionProvider GetProvider(object instance);

  /// <summary>Gets a type description provider for the specified type.</summary>
  /// <param name="type">The type to get a type description provider for.</param>
  /// <returns>A `System.ComponentModel.TypeDescriptionProvider` that corresponds with `type`.</returns>
  public TypeDescriptionProvider GetProvider(Type type);
}
