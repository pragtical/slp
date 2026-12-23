using System.Diagnostics.CodeAnalysis;

/// <summary>Suppresses reporting of a specific rule violation, allowing multiple suppressions on a single code artifact.</summary>
public class UnconditionalSuppressMessageAttribute : Attribute {

  /// <summary>Gets the category identifying the classification of the attribute.</summary>
  public string Category { get; }

  /// <summary>Gets the identifier of the analysis tool rule to be suppressed.</summary>
  public string CheckId { get; }

  /// <summary>Gets or sets the justification for suppressing the code analysis message.</summary>
  public string Justification { get; set; }

  /// <summary>Gets or sets an optional argument expanding on exclusion criteria.</summary>
  public string MessageId { get; set; }

  /// <summary>Gets or sets the scope of the code that is relevant for the attribute.</summary>
  public string Scope { get; set; }

  /// <summary>Gets or sets a fully qualified path that represents the target of the attribute.</summary>
  public string Target { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.UnconditionalSuppressMessageAttribute` class, specifying the category of the tool and the identifier for an analysis rule.</summary>
  /// <param name="category">The category for the attribute.</param>
  /// <param name="checkId">The identifier of the analysis rule the attribute applies to.</param>
  public UnconditionalSuppressMessageAttribute(string category, string checkId);
}
