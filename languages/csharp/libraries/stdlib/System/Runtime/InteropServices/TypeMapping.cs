using System.Runtime.InteropServices;

/// <summary>Represents an entry type for interop type-mapping logic.</summary>
public class TypeMapping {

  /// <summary>Returns the external type map generated for the current application.</summary>
  /// <returns>The requested type map.</returns>
  public static IReadOnlyDictionary<string,Type> GetOrCreateExternalTypeMapping<TTypeMapGroup>();

  /// <summary>Returns the associated type map generated for the current application.</summary>
  /// <returns>The requested type map.</returns>
  public static IReadOnlyDictionary<Type,Type> GetOrCreateProxyTypeMapping<TTypeMapGroup>();
}
