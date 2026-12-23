using System.Runtime.CompilerServices;

/// <summary>Indicates that a parameter captures the expression passed for another parameter as a string.</summary>
public class CallerArgumentExpressionAttribute : Attribute {

  /// <summary>Gets the name of the parameter whose expression should be captured as a string.</summary>
  /// <returns>The name of the parameter whose expression should be captured.</returns>
  public string ParameterName { get; }

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.CallerArgumentExpressionAttribute` class.</summary>
  /// <param name="parameterName">The name of the parameter whose expression should be captured as a string.</param>
  public CallerArgumentExpressionAttribute(string parameterName);
}
