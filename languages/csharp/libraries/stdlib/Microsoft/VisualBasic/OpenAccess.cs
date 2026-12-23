using Microsoft.VisualBasic;

/// <summary>Indicates how to open a file when calling file-access functions.</summary>
public enum OpenAccess {

  /// <summary>Read and write access permitted. This is the default.</summary>
  Default,

  /// <summary>Read access permitted.</summary>
  Read,

  /// <summary>Write access permitted.</summary>
  Write,

  /// <summary>Read and write access permitted.</summary>
  ReadWrite,
}
