using System.Runtime.CompilerServices;

/// <summary>Specifies the priority of a member in overload resolution. When unspecified, the default priority is 0.</summary>
public class OverloadResolutionPriorityAttribute : Attribute {

  /// <summary>The priority of the member. Higher numbers are prioritized, lower numbers are deprioritized.</summary>
  public int Priority { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.OverloadResolutionPriorityAttribute` class.</summary>
  /// <param name="priority">The priority of the attributed member. Higher numbers are prioritized, lower numbers are deprioritized. 0 is the default if no attribute is present.</param>
  public OverloadResolutionPriorityAttribute(int priority);
}
