using System.Reflection;

/// <summary>Attaches a modifier to parameters so that binding can work with parameter signatures in which the types have been modified.</summary>
public struct ParameterModifier {

  /// <summary>Gets or sets a value that specifies whether the parameter at the specified index position is to be modified by the current `System.Reflection.ParameterModifier`.</summary>
  /// <param name="index">The index position of the parameter whose modification status is being examined or set.</param>
  /// <returns>`true` if the parameter at this index position is to be modified by this `System.Reflection.ParameterModifier`; otherwise, `false`.</returns>
  public bool Item { get; set; }

  /// <summary>Initializes a new instance of the `System.Reflection.ParameterModifier` structure representing the specified number of parameters.</summary>
  /// <param name="parameterCount">The number of parameters.</param>
  /// <exception cref="T:System.ArgumentException">`parameterCount` is negative.</exception>
  public ParameterModifier(int parameterCount);
}
