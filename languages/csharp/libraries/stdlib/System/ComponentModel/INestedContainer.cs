using System.ComponentModel;

/// <summary>Provides functionality for nested containers, which logically contain zero or more other components and are owned by a parent component.</summary>
public interface INestedContainer {

  /// <summary>Gets the owning component for the nested container.</summary>
  /// <returns>The `System.ComponentModel.IComponent` that owns the nested container.</returns>
  public IComponent Owner { get; }
}
