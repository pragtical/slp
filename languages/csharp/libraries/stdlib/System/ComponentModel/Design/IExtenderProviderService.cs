using System.ComponentModel.Design;

/// <summary>Provides an interface for adding and removing extender providers at design time.</summary>
public interface IExtenderProviderService {

  /// <summary>Adds the specified extender provider.</summary>
  /// <param name="provider">The extender provider to add.</param>
  public void AddExtenderProvider(IExtenderProvider provider);

  /// <summary>Removes the specified extender provider.</summary>
  /// <param name="provider">The extender provider to remove.</param>
  public void RemoveExtenderProvider(IExtenderProvider provider);
}
