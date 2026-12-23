using System.Xml.Serialization;

/// <summary>Describes the context in which a set of schema is bound to .NET code entities.</summary>
public class ImportContext {

  /// <summary>Gets a value that determines whether custom types are shared.</summary>
  /// <returns>`true`, if custom types are shared among schema; otherwise, `false`.</returns>
  public bool ShareTypes { get; }

  /// <summary>Gets a set of code entities to which the context applies.</summary>
  /// <returns>A `System.Xml.Serialization.CodeIdentifiers` that specifies the code entities to which the context applies.</returns>
  public CodeIdentifiers TypeIdentifiers { get; }

  /// <summary>Gets a collection of warnings that are generated when importing the code entity descriptions.</summary>
  /// <returns>A `System.Collections.Specialized.StringCollection` that contains warnings that were generated when importing the code entity descriptions.</returns>
  public StringCollection Warnings { get; }

  /// <summary>Initializes a new instance of the `System.Xml.Serialization.ImportContext` class for the given code identifiers, with the given type-sharing option.</summary>
  /// <param name="identifiers">The code entities to which the context applies.</param>
  /// <param name="shareTypes">A `System.Boolean` value that determines whether custom types are shared among schema.</param>
  public ImportContext(CodeIdentifiers identifiers, bool shareTypes);
}
