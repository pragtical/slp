using System.Diagnostics;

/// <summary>Specifies that the type has a visualizer. This class cannot be inherited.</summary>
public class DebuggerVisualizerAttribute : Attribute {

  /// <summary>Gets or sets the description of the visualizer.</summary>
  /// <returns>The description of the visualizer.</returns>
  public string Description { get; set; }

  /// <summary>Gets or sets the target type when the attribute is applied at the assembly level.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value cannot be set because it is `null`.</exception>
  /// <returns>The type that is the target of the visualizer.</returns>
  public Type Target { get; set; }

  /// <summary>Gets or sets the fully qualified type name when the attribute is applied at the assembly level.</summary>
  /// <returns>The fully qualified type name of the target type.</returns>
  public string TargetTypeName { get; set; }

  /// <summary>Gets the fully qualified type name of the visualizer object source.</summary>
  /// <returns>The fully qualified type name of the visualizer object source.</returns>
  public string VisualizerObjectSourceTypeName { get; }

  /// <summary>Gets the fully qualified type name of the visualizer.</summary>
  /// <returns>The fully qualified visualizer type name.</returns>
  public string VisualizerTypeName { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerVisualizerAttribute` class, specifying the type name of the visualizer.</summary>
  /// <param name="visualizerTypeName">The fully qualified type name of the visualizer.</param>
  public DebuggerVisualizerAttribute(string visualizerTypeName);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerVisualizerAttribute` class, specifying the type name of the visualizer and the type name of the visualizer object source.</summary>
  /// <param name="visualizerTypeName">The fully qualified type name of the visualizer.</param>
  /// <param name="visualizerObjectSourceTypeName">The fully qualified type name of the visualizer object source.</param>
  public DebuggerVisualizerAttribute(string visualizerTypeName, string visualizerObjectSourceTypeName);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerVisualizerAttribute` class, specifying the type name of the visualizer and the type of the visualizer object source.</summary>
  /// <param name="visualizerTypeName">The fully qualified type name of the visualizer.</param>
  /// <param name="visualizerObjectSource">The type of the visualizer object source.</param>
  /// <exception cref="T:System.ArgumentNullException">`visualizerObjectSource` is `null`.</exception>
  public DebuggerVisualizerAttribute(string visualizerTypeName, Type visualizerObjectSource);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerVisualizerAttribute` class, specifying the type of the visualizer.</summary>
  /// <param name="visualizer">The type of the visualizer.</param>
  /// <exception cref="T:System.ArgumentNullException">`visualizer` is `null`.</exception>
  public DebuggerVisualizerAttribute(Type visualizer);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerVisualizerAttribute` class, specifying the type of the visualizer and the type name of the visualizer object source.</summary>
  /// <param name="visualizer">The type of the visualizer.</param>
  /// <param name="visualizerObjectSourceTypeName">The fully qualified type name of the visualizer object source.</param>
  /// <exception cref="T:System.ArgumentNullException">`visualizer` is `null`.</exception>
  public DebuggerVisualizerAttribute(Type visualizer, string visualizerObjectSourceTypeName);

  /// <summary>Initializes a new instance of the `System.Diagnostics.DebuggerVisualizerAttribute` class, specifying the type of the visualizer and the type of the visualizer object source.</summary>
  /// <param name="visualizer">The type of the visualizer.</param>
  /// <param name="visualizerObjectSource">The type of the visualizer object source.</param>
  /// <exception cref="T:System.ArgumentNullException">`visualizerObjectSource` is `null`.</exception>
  public DebuggerVisualizerAttribute(Type visualizer, Type visualizerObjectSource);
}
