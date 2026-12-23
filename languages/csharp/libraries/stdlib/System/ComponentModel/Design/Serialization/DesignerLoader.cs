using System.ComponentModel.Design.Serialization;

/// <summary>Provides a basic designer loader interface that can be used to implement a custom designer loader.</summary>
public class DesignerLoader {

  /// <summary>Gets a value indicating whether the loader is currently loading a document.</summary>
  /// <returns>`true` if the loader is currently loading a document; otherwise, `false`.</returns>
  public bool Loading { get; }

  /// <summary>Begins loading a designer.</summary>
  /// <param name="host">The loader host through which this loader loads components.</param>
  public void BeginLoad(IDesignerLoaderHost host);

  /// <summary>Releases all resources used by the `System.ComponentModel.Design.Serialization.DesignerLoader`.</summary>
  public void Dispose();

  /// <summary>Writes cached changes to the location that the designer was loaded from.</summary>
  public void Flush();
}
