using Microsoft.Extensions.Logging;

/// <summary>Identifies a logging event. The primary identifier is the "Id" property, with the "Name" property providing a short description of this type of event.</summary>
public struct EventId {

  /// <summary>Gets the numeric identifier for this event.</summary>
  public int Id { get; }

  /// <summary>Gets the name of this event.</summary>
  public string Name { get; }

  /// <summary>Initializes an instance of the `Microsoft.Extensions.Logging.EventId` struct.</summary>
  /// <param name="id">The numeric identifier for this event.</param>
  /// <param name="name">The name of this event.</param>
  public EventId(int id, string name = default);

  /// <summary>Compares the current instance to another object of the same type. Two events are equal if they have the same ID.</summary>
  /// <param name="other">An object to compare with this object.</param>
  /// <returns>`true` if the current object is equal to `other`; otherwise, `false`.</returns>
  public bool Equals(EventId other);

  /// <summary>Call `Equals(obj)` to obtain a `bool` value.</summary>
  public bool Equals(object obj);

  /// <summary>Call `GetHashCode()` to obtain a `int` value.</summary>
  public int GetHashCode();

  /// <summary>Call `ToString()` to obtain a `string` value.</summary>
  public string ToString();
}
