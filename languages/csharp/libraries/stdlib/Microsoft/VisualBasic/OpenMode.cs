using Microsoft.VisualBasic;

/// <summary>Indicates how to open a file when calling file-access functions.</summary>
public enum OpenMode {

  /// <summary>File opened for read access.</summary>
  Input,

  /// <summary>File opened for write access.</summary>
  Output,

  /// <summary>File opened for random access.</summary>
  Random,

  /// <summary>File opened to append to it. Default.</summary>
  Append,

  /// <summary>File opened for binary access.</summary>
  Binary,
}
