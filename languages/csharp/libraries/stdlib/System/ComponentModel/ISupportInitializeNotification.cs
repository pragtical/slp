using System.ComponentModel;

/// <summary>Allows coordination of initialization for a component and its dependent properties.</summary>
public interface ISupportInitializeNotification {

  /// <summary>Gets a value indicating whether the component is initialized.</summary>
  /// <returns>`true` to indicate the component has completed initialization; otherwise, `false`.</returns>
  public bool IsInitialized { get; }

  /// <summary>Occurs when initialization of the component is completed.</summary>
  public event EventHandler Initialized;
}
