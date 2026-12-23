using System.Diagnostics.CodeAnalysis;

/// <summary>Specifies that the output will be non-null if the named parameter is non-null.</summary>
public class NotNullIfNotNullAttribute : Attribute {

  /// <summary>Gets the associated parameter name.</summary>
  /// <returns>The associated parameter name. The output will be non-null if the argument to the parameter specified is non-null.</returns>
  public string ParameterName { get; }

  /// <summary>Initializes the attribute with the associated parameter name.</summary>
  /// <param name="parameterName">The associated parameter name. The output will be non-null if the argument to the parameter specified is non-null.</param>
  public NotNullIfNotNullAttribute(string parameterName);
}
