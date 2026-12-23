using System.Linq.Expressions;

/// <summary>Stores information necessary to emit debugging symbol information for a source file, in particular the file name and unique language identifier.</summary>
public class SymbolDocumentInfo {

  /// <summary>Returns the document type's unique identifier, if any.</summary>
  /// <returns>The document type's unique identifier. The default is the GUID for a text file.</returns>
  public Guid DocumentType { get; }

  /// <summary>The source file name.</summary>
  /// <returns>The string representing the source file name.</returns>
  public string FileName { get; }

  /// <summary>Returns the language's unique identifier, if any.</summary>
  /// <returns>The language's unique identifier.</returns>
  public Guid Language { get; }

  /// <summary>Returns the language vendor's unique identifier, if any.</summary>
  /// <returns>The language vendor's unique identifier.</returns>
  public Guid LanguageVendor { get; }
}
