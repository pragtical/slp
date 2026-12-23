using System.Diagnostics;

/// <summary>Indicates to compilers that a method call or attribute should be ignored unless a specified conditional compilation symbol is defined.</summary>
public class ConditionalAttribute : Attribute {

  /// <summary>Gets the conditional compilation symbol that is associated with the `System.Diagnostics.ConditionalAttribute` attribute.</summary>
  /// <returns>A string that specifies the case-sensitive conditional compilation symbol that is associated with the `System.Diagnostics.ConditionalAttribute` attribute.</returns>
  public string ConditionString { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.ConditionalAttribute` class.</summary>
  /// <param name="conditionString">A string that specifies the case-sensitive conditional compilation symbol that is associated with the attribute.</param>
  public ConditionalAttribute(string conditionString);
}
