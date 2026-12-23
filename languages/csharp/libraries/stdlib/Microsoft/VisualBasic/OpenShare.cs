using Microsoft.VisualBasic;

/// <summary>Indicates how to open a file when calling file-access functions.</summary>
public enum OpenShare {

  /// <summary>`LockReadWrite`. This is the default.</summary>
  Default,

  /// <summary>Other processes cannot read or write to the file.</summary>
  LockReadWrite,

  /// <summary>Other processes cannot write to the file.</summary>
  LockWrite,

  /// <summary>Other processes cannot read the file.</summary>
  LockRead,

  /// <summary>Any process can read or write to the file.</summary>
  Shared,
}
