using System.Runtime.CompilerServices;

/// <summary>Indicates the name by which an indexer is known in programming languages that do not support indexers directly.</summary>
public class IndexerNameAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.CompilerServices.IndexerNameAttribute` class.</summary>
  /// <param name="indexerName">The name of the indexer, as shown to other languages.</param>
  public IndexerNameAttribute(string indexerName);
}
