using System.Data.Common;

/// <summary>Represents a set of static methods for creating one or more instances of `System.Data.Common.DbProviderFactory` classes.</summary>
public class DbProviderFactories {

  /// <summary>Returns an instance of a `System.Data.Common.DbProviderFactory`.</summary>
  /// <param name="connection">The connection used.</param>
  /// <returns>An instance of a `System.Data.Common.DbProviderFactory` for a specified connection.</returns>
  public static DbProviderFactory GetFactory(DbConnection connection);

  /// <summary>Returns an instance of a `System.Data.Common.DbProviderFactory`.</summary>
  /// <param name="providerRow">`System.Data.DataRow` containing the provider's configuration information.</param>
  /// <returns>An instance of a `System.Data.Common.DbProviderFactory` for a specified `System.Data.DataRow`.</returns>
  public static DbProviderFactory GetFactory(DataRow providerRow);

  /// <summary>Returns an instance of a `System.Data.Common.DbProviderFactory`.</summary>
  /// <param name="providerInvariantName">Invariant name of a provider.</param>
  /// <returns>An instance of a `System.Data.Common.DbProviderFactory` for a specified provider name.</returns>
  public static DbProviderFactory GetFactory(string providerInvariantName);

  /// <summary>Returns a `System.Data.DataTable` that contains information about all installed providers that implement `System.Data.Common.DbProviderFactory`.</summary>
  /// <returns>A `System.Data.DataTable` containing `System.Data.DataRow` objects that contain the following data: ``` Column ordinal`` Column name`` Description```` 0`` Name`` Human-readable name for the data provider.```` 1`` Description`` Human-readable description of the data provider.```` 2`` InvariantName`` Name that can be used programmatically to refer to the data provider.```` 3`` AssemblyQualifiedName`` Fully qualified name of the factory class, which contains enough information to instantiate the object.```</returns>
  public static DataTable GetFactoryClasses();

  /// <summary>Returns the invariant provider names for all registered instances of `System.Data.Common.DbProviderFactory`.</summary>
  /// <returns>The invariant provider names for all registered instances of `System.Data.Common.DbProviderFactory`.</returns>
  public static IEnumerable<string> GetProviderInvariantNames();

  /// <summary>Registers an instance of `System.Data.Common.DbProviderFactory` under the specified invariant provider name.</summary>
  /// <param name="providerInvariantName">The invariant provider name under which to register the provider.</param>
  /// <param name="factory">The instance of the provider factory to be registered.</param>
  public static void RegisterFactory(string providerInvariantName, DbProviderFactory factory);

  /// <summary>Registers a `System.Data.Common.DbProviderFactory` with the given assembly-qualified name under the specified invariant provider name.</summary>
  /// <param name="providerInvariantName">The invariant provider name under which to register the provider.</param>
  /// <param name="factoryTypeAssemblyQualifiedName">The assembly-qualified name for a `System.Data.Common.DbProviderFactory`.</param>
  public static void RegisterFactory(string providerInvariantName, string factoryTypeAssemblyQualifiedName);

  /// <summary>Registers a `System.Data.Common.DbProviderFactory` with the given type under the specified invariant provider name.</summary>
  /// <param name="providerInvariantName">The invariant provider name under which to register the provider.</param>
  /// <param name="providerFactoryClass">The type representing a `System.Data.Common.DbProviderFactory`.</param>
  public static void RegisterFactory(string providerInvariantName, Type providerFactoryClass);

  /// <summary>Attempts to get the `System.Data.Common.DbProviderFactory` registered under the specified invariant provider name.</summary>
  /// <param name="providerInvariantName">The invariant provider name to look up.</param>
  /// <param name="factory">When this method returns, contains the `System.Data.Common.DbProviderFactory` associated with the specified invariant provider name, if the name is found; otherwise, `null`. This parameter is passed uninitialized.</param>
  /// <returns>`true` if a provider is registered under the specified invariant provider name; otherwise, `false`.</returns>
  public static bool TryGetFactory(string providerInvariantName, out DbProviderFactory factory);

  /// <summary>Removes a `System.Data.Common.DbProviderFactory` registration for the given provider invariant name.</summary>
  /// <param name="providerInvariantName">The invariant provider name of the registration to remove.</param>
  /// <returns>`true` if the registration is successfully found and removed; otherwise, `false`. This method returns `false` if a registration for `providerInvariantName` is not found.</returns>
  public static bool UnregisterFactory(string providerInvariantName);
}
