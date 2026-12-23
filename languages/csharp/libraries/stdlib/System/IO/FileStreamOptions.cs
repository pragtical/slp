using System.IO;

/// <summary>Defines a variety of configuration options for `System.IO.FileStream`.</summary>
public class FileStreamOptions {

  /// <summary>A bitwise combination of the enumeration values that determines how the file can be accessed by the `System.IO.FileStream` object. This also determines the values returned by the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `System.IO.FileStream` object.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` contains an invalid value.</exception>
  /// <returns>A bitwise combination of the `System.IO.FileAccess` enum flags.</returns>
  public FileAccess Access { get; set; }

  /// <summary>The size of the buffer used by `System.IO.FileStream` for buffering. The default buffer size is 4096. 0 or 1 means that buffering should be disabled. Negative values are not allowed.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is negative.</exception>
  /// <returns>A non-negative number that represents the buffer size used by `System.IO.FileStream` for buffering.</returns>
  public int BufferSize { get; set; }

  /// <summary>One of the enumeration values that determines how to open or create the file.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` contains an invalid value.</exception>
  /// <returns>One of the enumeration values of the `System.IO.FileMode` enum.</returns>
  public FileMode Mode { get; set; }

  /// <summary>A bitwise combination of the enumeration values that specifies additional file options. The default value is `System.IO.FileOptions.None`, which indicates synchronous IO.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` contains an invalid value.</exception>
  /// <returns>A bitwise combination of the `System.IO.FileOptions` enum flags.</returns>
  public FileOptions Options { get; set; }

  /// <summary>The initial allocation size in bytes for the file. A positive value is effective only when a regular file is being created or overwritten (`System.IO.FileMode.Create` or `System.IO.FileMode.CreateNew`). Negative values are not allowed. In other cases (including the default 0 value), it's ignored. This value is a hint and is not a strong guarantee. It is not supported on Web Assembly (WASM) and FreeBSD (the value is ignored). For Windows, Linux and macOS we will try to preallocate the disk space to fill the requested allocation size. If that turns out to be impossible, the operation is going to throw an exception. The final file length (EOF) will be determined by the number of bytes written to the file.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` is negative.</exception>
  /// <returns>A non-negative number that represents the initial allocation size in bytes for the file.</returns>
  public long PreallocationSize { get; set; }

  /// <summary>A bitwise combination of the enumeration values that determines how the file will be shared by processes. The default value is `System.IO.FileShare.Read`.</summary>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`value` contains an invalid value.</exception>
  /// <returns>A bitwise combination of the `System.IO.FileShare` enum flags.</returns>
  public FileShare Share { get; set; }

  /// <summary>Gets or sets the Unix file mode used when a new file is created.</summary>
  /// <exception cref="T:System.ArgumentException">`value` is an invalid file mode.</exception>
  public Nullable<UnixFileMode> UnixCreateMode { get; set; }

  /// <summary>Initializes a `System.IO.FileStreamOptions` instance with default values.</summary>
  public FileStreamOptions();
}
