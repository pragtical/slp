using System.ComponentModel;

/// <summary>Specifies which event is raised on initialization. This class cannot be inherited.</summary>
public class InitializationEventAttribute : Attribute {

  /// <summary>Gets the name of the initialization event.</summary>
  /// <returns>The name of the initialization event.</returns>
  public string EventName { get; }

  /// <summary>Initializes a new instance of the `System.ComponentModel.InitializationEventAttribute` class.</summary>
  /// <param name="eventName">The name of the initialization event.</param>
  public InitializationEventAttribute(string eventName);
}
