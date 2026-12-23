using System.Diagnostics.CodeAnalysis;

/// <summary>Suppresses reporting of a specific code analysis rule violation, allowing multiple suppressions on a single code artifact. Does not apply to compiler diagnostics.</summary>
public class SuppressMessageAttribute : Attribute {

  /// <summary>Gets the category identifying the classification of the attribute.</summary>
  /// <returns>The category identifying the attribute.</returns>
  public string Category { get; }

  /// <summary>Gets the identifier of the code analysis tool rule to be suppressed.</summary>
  /// <returns>The identifier of the code analysis tool rule to be suppressed.</returns>
  public string CheckId { get; }

  /// <summary>Gets or sets the justification for suppressing the code analysis message.</summary>
  /// <returns>The justification for suppressing the message.</returns>
  public string Justification { get; set; }

  /// <summary>Gets or sets the expanded exclusion criteria.</summary>
  /// <returns>A string containing the expanded exclusion criteria.</returns>
  public string MessageId { get; set; }

  /// <summary>Gets or sets the scope of the code that is relevant for the attribute.</summary>
  /// <returns>The scope of the code that is relevant for the attribute.</returns>
  public string Scope { get; set; }

  /// <summary>Gets or sets a fully qualified path that represents the code analysis target.</summary>
  /// <returns>A fully qualified path that represents the code analysis target.</returns>
  public string Target { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.SuppressMessageAttribute` class, specifying the category of the code analysis tool and the identifier for an analysis rule.</summary>
  /// <param name="category">The category for the attribute.</param>
  /// <param name="checkId">The identifier of the analysis tool rule the attribute applies to.</param>
  public SuppressMessageAttribute(string category, string checkId);
}
