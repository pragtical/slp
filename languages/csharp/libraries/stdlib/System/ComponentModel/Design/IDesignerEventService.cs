using System.ComponentModel.Design;

/// <summary>Provides event notifications when root designers are added and removed, when a selected component changes, and when the current root designer changes.</summary>
public interface IDesignerEventService {

  /// <summary>Gets the root designer for the currently active document.</summary>
  /// <returns>The currently active document, or `null` if there is no active document.</returns>
  public IDesignerHost ActiveDesigner { get; }

  /// <summary>Gets a collection of root designers for design documents that are currently active in the development environment.</summary>
  /// <returns>A `System.ComponentModel.Design.DesignerCollection` containing the root designers that have been created and not yet disposed.</returns>
  public DesignerCollection Designers { get; }

  /// <summary>Occurs when the current root designer changes.</summary>
  public event ActiveDesignerEventHandler ActiveDesignerChanged;

  /// <summary>Occurs when a root designer is created.</summary>
  public event DesignerEventHandler DesignerCreated;

  /// <summary>Occurs when a root designer for a document is disposed.</summary>
  public event DesignerEventHandler DesignerDisposed;

  /// <summary>Occurs when the current design-view selection changes.</summary>
  public event EventHandler SelectionChanged;
}
