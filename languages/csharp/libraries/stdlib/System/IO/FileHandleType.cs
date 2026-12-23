using System.IO;

/// <summary>Use `FileHandleType` from `System.IO.FileHandleType`.</summary>
public enum FileHandleType {

  /// <summary>Read `FileHandleType.Unknown` as a `FileHandleType` value.</summary>
  Unknown,

  /// <summary>Read `FileHandleType.RegularFile` as a `FileHandleType` value.</summary>
  RegularFile,

  /// <summary>Read `FileHandleType.Pipe` as a `FileHandleType` value.</summary>
  Pipe,

  /// <summary>Read `FileHandleType.Socket` as a `FileHandleType` value.</summary>
  Socket,

  /// <summary>Read `FileHandleType.CharacterDevice` as a `FileHandleType` value.</summary>
  CharacterDevice,

  /// <summary>Read `FileHandleType.Directory` as a `FileHandleType` value.</summary>
  Directory,

  /// <summary>Read `FileHandleType.SymbolicLink` as a `FileHandleType` value.</summary>
  SymbolicLink,

  /// <summary>Read `FileHandleType.BlockDevice` as a `FileHandleType` value.</summary>
  BlockDevice,
}
