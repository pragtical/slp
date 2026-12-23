using System.Reflection.PortableExecutable;

/// <summary>Provides options that specify how sections of a PE image are read from a stream.</summary>
public enum PEStreamOptions {

  /// <summary>By default, the stream is disposed when the `System.Reflection.PortableExecutable.PEReader` is disposed, and sections of the PE image are read lazily.</summary>
  Default,

  /// <summary>Keeps the stream open when the `System.Reflection.PortableExecutable.PEReader` is disposed.</summary>
  LeaveOpen,

  /// <summary>Reads the metadata section into memory right away. Reading from other sections of the file is not allowed (`System.InvalidOperationException` is thrown by the `System.Reflection.PortableExecutable.PEReader`). `System.Reflection.PortableExecutable.PEReader` closes the stream automatically by the time the constructor returns unless `System.Reflection.PortableExecutable.PEStreamOptions.LeaveOpen` is specified. The underlying file may be closed and even deleted after `System.Reflection.PortableExecutable.PEReader` is constructed.</summary>
  PrefetchMetadata,

  /// <summary>Reads the entire image into memory right away. `System.Reflection.PortableExecutable.PEReader` closes the stream automatically by the time the constructor returns unless `System.Reflection.PortableExecutable.PEStreamOptions.LeaveOpen` is specified.</summary>
  PrefetchEntireImage,

  /// <summary>Indicates that the underlying PE image has been loaded into memory by the OS loader.</summary>
  IsLoadedImage,
}
