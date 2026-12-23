using System.ComponentModel.Design;

/// <summary>Discovers available types at design time.</summary>
public interface ITypeDiscoveryService {

  /// <summary>Retrieves the list of available types.</summary>
  /// <param name="baseType">The base type to match. Can be `null`.</param>
  /// <param name="excludeGlobalTypes">Indicates whether types from all referenced assemblies should be checked.</param>
  /// <returns>A collection of types that match the criteria specified by `baseType` and `excludeGlobalTypes`.</returns>
  public ICollection GetTypes(Type baseType, bool excludeGlobalTypes);
}
