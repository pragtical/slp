using System.ComponentModel;

/// <summary>Provides the base implementation for the `System.ComponentModel.INestedContainer` interface, which enables containers to have an owning component.</summary>
public class NestedContainer : Container {

  /// <summary>Gets the owning component for this nested container.</summary>
  /// <returns>The `System.ComponentModel.IComponent` that owns this nested container.</returns>
  public IComponent Owner { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.NestedContainer` class.</summary>
  /// <param name="owner">The `System.ComponentModel.IComponent` that owns this nested container.</param>
  /// <exception cref="T:System.ArgumentNullException">`owner` is `null`.</exception>
  public NestedContainer(IComponent owner);
}
