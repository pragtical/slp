using System.ComponentModel.Design;

/// <summary>Provides support for root-level designer view technologies.</summary>
public interface IRootDesigner {

  /// <summary>Gets the set of technologies that this designer can support for its display.</summary>
  /// <returns>An array of supported `System.ComponentModel.Design.ViewTechnology` values.</returns>
  public ViewTechnology[] SupportedTechnologies { get; }

  /// <summary>Gets a view object for the specified view technology.</summary>
  /// <param name="technology">A `System.ComponentModel.Design.ViewTechnology` that indicates a particular view technology.</param>
  /// <exception cref="T:System.ArgumentException">The specified view technology is not supported or does not exist.</exception>
  /// <returns>An object that represents the view for this designer.</returns>
  public object GetView(ViewTechnology technology);
}
