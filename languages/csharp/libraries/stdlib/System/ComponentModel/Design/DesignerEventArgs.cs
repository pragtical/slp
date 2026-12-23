using System.ComponentModel.Design;

/// <summary>Provides data for the `System.ComponentModel.Design.IDesignerEventService.DesignerCreated` and `System.ComponentModel.Design.IDesignerEventService.DesignerDisposed` events.</summary>
public class DesignerEventArgs : EventArgs {

  /// <summary>Gets the host of the document.</summary>
  /// <returns>The `System.ComponentModel.Design.IDesignerHost` of the document.</returns>
  public IDesignerHost Designer { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.Design.DesignerEventArgs` class.</summary>
  /// <param name="host">The `System.ComponentModel.Design.IDesignerHost` of the document.</param>
  public DesignerEventArgs(IDesignerHost host);
}
