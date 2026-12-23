using System.ComponentModel;

/// <summary>Indicates whether a class converts property change events to `System.ComponentModel.IBindingList.ListChanged` events.</summary>
public interface IRaiseItemChangedEvents {

  /// <summary>Gets a value indicating whether the `System.ComponentModel.IRaiseItemChangedEvents` object raises `System.ComponentModel.IBindingList.ListChanged` events.</summary>
  /// <returns>`true` if the `System.ComponentModel.IRaiseItemChangedEvents` object raises `System.ComponentModel.IBindingList.ListChanged` events when one of its property values changes; otherwise, `false`.</returns>
  public bool RaisesItemChangedEvents { get; }
}
