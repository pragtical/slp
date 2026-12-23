using System.Diagnostics.CodeAnalysis;

/// <summary>Indicates that the specified member requires assembly files to be on disk.</summary>
public class RequiresAssemblyFilesAttribute : Attribute {

  /// <summary>Gets an optional message that contains information about the need for assembly files to be on disk.</summary>
  public string Message { get; }

  /// <summary>Gets or sets an optional URL that contains more information about the member, why it requires assembly files to be on disk, and what options a consumer has to deal with it.</summary>
  public string Url { get; set; }

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.RequiresAssemblyFilesAttribute` class.</summary>
  public RequiresAssemblyFilesAttribute();

  /// <summary>Initializes a new instance of the `System.Diagnostics.CodeAnalysis.RequiresAssemblyFilesAttribute` class.</summary>
  /// <param name="message">A message that contains information about the need for assembly files to be on disk.</param>
  public RequiresAssemblyFilesAttribute(string message);
}
