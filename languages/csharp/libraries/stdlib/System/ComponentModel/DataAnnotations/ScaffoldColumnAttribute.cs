using System.ComponentModel.DataAnnotations;

/// <summary>Specifies whether a class or data column uses scaffolding.</summary>
public class ScaffoldColumnAttribute : Attribute {

  /// <summary>Gets or sets the value that specifies whether scaffolding is enabled.</summary>
  /// <returns>`true` if scaffolding is enabled; otherwise, `false`.</returns>
  public bool Scaffold { get; }

  /// <summary>Initializes a new instance of `System.ComponentModel.DataAnnotations.ScaffoldColumnAttribute` using the `System.ComponentModel.DataAnnotations.ScaffoldColumnAttribute.Scaffold` property.</summary>
  /// <param name="scaffold">The value that specifies whether scaffolding is enabled.</param>
  public ScaffoldColumnAttribute(bool scaffold);
}
