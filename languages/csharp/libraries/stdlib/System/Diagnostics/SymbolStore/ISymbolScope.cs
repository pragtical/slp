using System.Diagnostics.SymbolStore;

/// <summary>Represents a lexical scope within `System.Diagnostics.SymbolStore.ISymbolMethod`, providing access to the start and end offsets of the scope, as well as its child and parent scopes.</summary>
public interface ISymbolScope {

  /// <summary>Gets the end offset of the current lexical scope.</summary>
  /// <returns>The end offset of the current lexical scope.</returns>
  public int EndOffset { get; }

  /// <summary>Gets the method that contains the current lexical scope.</summary>
  /// <returns>The method that contains the current lexical scope.</returns>
  public ISymbolMethod Method { get; }

  /// <summary>Gets the parent lexical scope of the current scope.</summary>
  /// <returns>The parent lexical scope of the current scope.</returns>
  public ISymbolScope Parent { get; }

  /// <summary>Gets the start offset of the current lexical scope.</summary>
  /// <returns>The start offset of the current lexical scope.</returns>
  public int StartOffset { get; }

  /// <summary>Gets the child lexical scopes of the current lexical scope.</summary>
  /// <returns>The child lexical scopes that of the current lexical scope.</returns>
  public ISymbolScope[] GetChildren();

  /// <summary>Gets the local variables within the current lexical scope.</summary>
  /// <returns>The local variables within the current lexical scope.</returns>
  public ISymbolVariable[] GetLocals();

  /// <summary>Gets the namespaces that are used within the current scope.</summary>
  /// <returns>The namespaces that are used within the current scope.</returns>
  public ISymbolNamespace[] GetNamespaces();
}
