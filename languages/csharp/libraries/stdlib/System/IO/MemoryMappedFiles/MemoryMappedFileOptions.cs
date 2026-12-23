using System.IO.MemoryMappedFiles;

/// <summary>Provides memory allocation options for memory-mapped files.</summary>
public enum MemoryMappedFileOptions {

  /// <summary>No memory allocation options are applied.</summary>
  None,

  /// <summary>Memory allocation is delayed until a view is created with either the `System.IO.MemoryMappedFiles.MemoryMappedFile.CreateViewAccessor` or `System.IO.MemoryMappedFiles.MemoryMappedFile.CreateViewStream` method.</summary>
  DelayAllocatePages,
}
