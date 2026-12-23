using System.Diagnostics.CodeAnalysis;

/// <summary>Specifies that the method will not return if the associated `System.Boolean` parameter is passed the specified value.</summary>
public class DoesNotReturnIfAttribute : Attribute {

  /// <summary>Gets the condition parameter value.</summary>
  /// <returns>The condition parameter value. Code after the method is considered unreachable by diagnostics if the argument to the associated parameter matches this value.</returns>
  public bool ParameterValue { get; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.DoesNotReturnIfAttribute` class with the specified parameter value.</summary>
  /// <param name="parameterValue">The condition parameter value. Code after the method is considered unreachable by diagnostics if the argument to the associated parameter matches this value.</param>
  public DoesNotReturnIfAttribute(bool parameterValue);
}
