using System.ComponentModel;

/// <summary>Provides a simple list of delegates. This class cannot be inherited.</summary>
public class EventHandlerList {

  /// <summary>Gets or sets the delegate for the specified object.</summary>
  /// <param name="key">An object to find in the list.</param>
  /// <returns>The delegate for the specified key, or `null` if a delegate does not exist.</returns>
  public Delegate Item { get; set; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.EventHandlerList` class.</summary>
  public EventHandlerList();

  /// <summary>Adds a delegate to the list.</summary>
  /// <param name="key">The object that owns the event.</param>
  /// <param name="value">The delegate to add to the list.</param>
  public void AddHandler(object key, Delegate value);

  /// <summary>Adds a list of delegates to the current list.</summary>
  /// <param name="listToAddFrom">The list to add.</param>
  public void AddHandlers(EventHandlerList listToAddFrom);

  /// <summary>Disposes the delegate list.</summary>
  public void Dispose();

  /// <summary>Removes a delegate from the list.</summary>
  /// <param name="key">The object that owns the event.</param>
  /// <param name="value">The delegate to remove from the list.</param>
  public void RemoveHandler(object key, Delegate value);
}
