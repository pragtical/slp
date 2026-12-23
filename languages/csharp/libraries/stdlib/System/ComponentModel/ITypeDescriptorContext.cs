using System.ComponentModel;

/// <summary>Provides contextual information about a component, such as its container and property descriptor.</summary>
public interface ITypeDescriptorContext {

  /// <summary>Gets the container representing this `System.ComponentModel.TypeDescriptor` request.</summary>
  /// <returns>An `System.ComponentModel.IContainer` with the set of objects for this `System.ComponentModel.TypeDescriptor`; otherwise, `null` if there is no container or if the `System.ComponentModel.TypeDescriptor` does not use outside objects.</returns>
  public IContainer Container { get; }

  /// <summary>Gets the object that is connected with this type descriptor request.</summary>
  /// <returns>The object that invokes the method on the `System.ComponentModel.TypeDescriptor`; otherwise, `null` if there is no object responsible for the call.</returns>
  public object Instance { get; }

  /// <summary>Gets the `System.ComponentModel.PropertyDescriptor` that is associated with the given context item.</summary>
  /// <returns>The `System.ComponentModel.PropertyDescriptor` that describes the given context item; otherwise, `null` if there is no `System.ComponentModel.PropertyDescriptor` responsible for the call.</returns>
  public PropertyDescriptor PropertyDescriptor { get; }

  /// <summary>Raises the `System.ComponentModel.Design.IComponentChangeService.ComponentChanged` event.</summary>
  public void OnComponentChanged();

  /// <summary>Raises the `System.ComponentModel.Design.IComponentChangeService.ComponentChanging` event.</summary>
  /// <returns>`true` if this object can be changed; otherwise, `false`.</returns>
  public bool OnComponentChanging();
}
