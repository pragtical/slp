using System.Resources;

/// <summary>Instructs a `System.Resources.ResourceManager` object to ask for a particular version of a satellite assembly.</summary>
public class SatelliteContractVersionAttribute : Attribute {

  /// <summary>Gets the version of the satellite assemblies with the required resources.</summary>
  /// <returns>A string that contains the version of the satellite assemblies with the required resources.</returns>
  public string Version { get; }

  /// <summary>Initializes a new instance of the `System.Resources.SatelliteContractVersionAttribute` class.</summary>
  /// <param name="version">A string that specifies the version of the satellite assemblies to load.</param>
  /// <exception cref="T:System.ArgumentNullException">The `version` parameter is `null`.</exception>
  public SatelliteContractVersionAttribute(string version);
}
