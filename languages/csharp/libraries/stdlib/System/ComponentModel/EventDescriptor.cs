using System.ComponentModel;

/// <summary>Provides information about an event.</summary>
public class EventDescriptor : MemberDescriptor {

  /// <summary>When overridden in a derived class, gets the type of component this event is bound to.</summary>
  /// <returns>A `System.Type` that represents the type of component the event is bound to.</returns>
  public Type ComponentType { get; }

  /// <summary>When overridden in a derived class, gets the type of delegate for the event.</summary>
  /// <returns>A `System.Type` that represents the type of delegate for the event.</returns>
  public Type EventType { get; }

  /// <summary>When overridden in a derived class, gets a value indicating whether the event delegate is a multicast delegate.</summary>
  /// <returns>`true` if the event delegate is multicast; otherwise, `false`.</returns>
  public bool IsMulticast { get; }

  /// <summary>When overridden in a derived class, binds the event to the component.</summary>
  /// <param name="component">A component that provides events to the delegate.</param>
  /// <param name="value">A delegate that represents the method that handles the event.</param>
  public void AddEventHandler(object component, Delegate value);

  /// <summary>When overridden in a derived class, unbinds the delegate from the component so that the delegate will no longer receive events from the component.</summary>
  /// <param name="component">The component that the delegate is bound to.</param>
  /// <param name="value">The delegate to unbind from the component.</param>
  public void RemoveEventHandler(object component, Delegate value);
}
