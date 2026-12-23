using System.Diagnostics.SymbolStore;

/// <summary>Represents a symbol binder for managed code.</summary>
public interface ISymbolBinder1 {

  /// <summary>Gets the interface of the symbol reader for the current file.</summary>
  /// <param name="importer">An `System.IntPtr` that refers to the metadata import interface.</param>
  /// <param name="filename">The name of the file for which the reader interface is required.</param>
  /// <param name="searchPath">The search path used to locate the symbol file.</param>
  /// <returns>The `System.Diagnostics.SymbolStore.ISymbolReader` interface that reads the debugging symbols.</returns>
  public ISymbolReader GetReader(IntPtr importer, string filename, string searchPath);
}
