using System.ComponentModel;

/// <summary>Creates an instance of a particular type of property from a drop-down box within the `System.Windows.Forms.PropertyGrid`.</summary>
public class InstanceCreationEditor {

  /// <summary>Gets the specified text.</summary>
  /// <returns>The specified text.</returns>
  public string Text { get; }

  /// <summary>When overridden in a derived class, returns an instance of the specified type.</summary>
  /// <param name="context">The context information.</param>
  /// <param name="instanceType">The specified type.</param>
  /// <returns>An instance of the specified type or `null`.</returns>
  public object CreateInstance(ITypeDescriptorContext context, Type instanceType);
}
