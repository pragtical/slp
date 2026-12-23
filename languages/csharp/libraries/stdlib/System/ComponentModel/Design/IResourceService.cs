using System.ComponentModel.Design;

/// <summary>Provides an interface for designers to access resource readers and writers for specific `System.Globalization.CultureInfo` resource types.</summary>
public interface IResourceService {

  /// <summary>Locates the resource reader for the specified culture and returns it.</summary>
  /// <param name="info">The `System.Globalization.CultureInfo` of the resource for which to retrieve a resource reader.</param>
  /// <returns>An `System.Resources.IResourceReader` interface that contains the resources for the culture, or `null` if no resources for the culture exist.</returns>
  public IResourceReader GetResourceReader(CultureInfo info);

  /// <summary>Locates the resource writer for the specified culture and returns it.</summary>
  /// <param name="info">The `System.Globalization.CultureInfo` of the resource for which to create a resource writer.</param>
  /// <returns>An `System.Resources.IResourceWriter` interface for the specified culture.</returns>
  public IResourceWriter GetResourceWriter(CultureInfo info);
}
