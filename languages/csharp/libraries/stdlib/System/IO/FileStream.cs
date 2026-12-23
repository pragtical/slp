using System.IO;

/// <summary>Provides a `System.IO.Stream` for a file, supporting both synchronous and asynchronous read and write operations.</summary>
public class FileStream : Stream {

  /// <summary>Gets a value that indicates whether the current stream supports reading.</summary>
  /// <returns>`true` if the stream supports reading; `false` if the stream is closed or was opened with write-only access.</returns>
  public bool CanRead { get; }

  /// <summary>Gets a value that indicates whether the current stream supports seeking.</summary>
  /// <returns>`true` if the stream supports seeking; `false` if the stream is closed or if the `FileStream` was constructed from an operating-system handle such as a pipe or output to the console.</returns>
  public bool CanSeek { get; }

  /// <summary>Gets a value that indicates whether the current stream supports writing.</summary>
  /// <returns>`true` if the stream supports writing; `false` if the stream is closed or was opened with read-only access.</returns>
  public bool CanWrite { get; }

  /// <summary>Gets the operating system file handle for the file that the current `FileStream` object encapsulates.</summary>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <returns>The operating system file handle for the file encapsulated by this `FileStream` object, or -1 if the `FileStream` has been closed.</returns>
  public IntPtr Handle { get; }

  /// <summary>Gets a value that indicates whether the `FileStream` was opened asynchronously or synchronously.</summary>
  /// <returns>`true` if the `FileStream` was opened asynchronously; otherwise, `false`.</returns>
  public bool IsAsync { get; }

  /// <summary>Gets the length in bytes of the stream.</summary>
  /// <exception cref="T:System.NotSupportedException">`System.IO.FileStream.CanSeek` for this stream is `false`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as the file being closed, occurred.</exception>
  /// <returns>A long value representing the length of the stream in bytes.</returns>
  public long Length { get; }

  /// <summary>Gets the absolute path of the file opened in the `FileStream`.</summary>
  /// <returns>A string that is the absolute path of the file.</returns>
  public string Name { get; }

  /// <summary>Gets or sets the current position of this stream.</summary>
  /// <exception cref="T:System.NotSupportedException">The stream does not support seeking.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Attempted to set the position to a negative value.</exception>
  /// <exception cref="T:System.IO.EndOfStreamException">Attempted seeking past the end of a stream that does not support this.</exception>
  /// <returns>The current position of this stream.</returns>
  public long Position { get; set; }

  /// <summary>Gets a `Microsoft.Win32.SafeHandles.SafeFileHandle` object that represents the operating system file handle for the file that the current `System.IO.FileStream` object encapsulates.</summary>
  /// <returns>An object that represents the operating system file handle for the file that the current `System.IO.FileStream` object encapsulates.</returns>
  public SafeFileHandle SafeFileHandle { get; }

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class for the specified file handle, with the specified read/write permission.</summary>
  /// <param name="handle">A file handle for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="access">A bitwise combination of the enumeration values that sets the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object.</param>
  /// <exception cref="T:System.ArgumentException">`access` is not a field of `System.IO.FileAccess`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as a disk error, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified file handle, such as when `access` is `Write` or `ReadWrite` and the file handle is set for read-only access.</exception>
  public FileStream(SafeFileHandle handle, FileAccess access);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class for the specified file handle, with the specified read/write permission, and buffer size.</summary>
  /// <param name="handle">A file handle for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="access">A `System.IO.FileAccess` constant that sets the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object.</param>
  /// <param name="bufferSize">A positive `System.Int32` value greater than 0 indicating the buffer size. The default buffer size is 4096.</param>
  /// <exception cref="T:System.ArgumentException">The `handle` parameter is an invalid handle. -or- The `handle` parameter is a synchronous handle and it was used asynchronously.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `bufferSize` parameter is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as a disk error, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified file handle, such as when `access` is `Write` or `ReadWrite` and the file handle is set for read-only access.</exception>
  public FileStream(SafeFileHandle handle, FileAccess access, int bufferSize);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class for the specified file handle, with the specified read/write permission, buffer size, and synchronous or asynchronous state.</summary>
  /// <param name="handle">A file handle for the file that this `FileStream` object will encapsulate.</param>
  /// <param name="access">A bitwise combination of the enumeration values that sets the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object.</param>
  /// <param name="bufferSize">A positive `System.Int32` value greater than 0 indicating the buffer size. The default buffer size is 4096.</param>
  /// <param name="isAsync">`true` if the handle was opened asynchronously (that is, in overlapped I/O mode); otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">The `handle` parameter is an invalid handle. -or- The `handle` parameter is a synchronous handle and it was used asynchronously.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The `bufferSize` parameter is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as a disk error, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified file handle, such as when `access` is `Write` or `ReadWrite` and the file handle is set for read-only access.</exception>
  public FileStream(SafeFileHandle handle, FileAccess access, int bufferSize, bool isAsync);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class for the specified file handle, with the specified read/write permission.</summary>
  /// <param name="handle">A file handle for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="access">A bitwise combination of the enumeration values that sets the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object.</param>
  /// <exception cref="T:System.ArgumentException">`access` is not a field of `System.IO.FileAccess`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as a disk error, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified file handle, such as when `access` is `Write` or `ReadWrite` and the file handle is set for read-only access.</exception>
  public FileStream(IntPtr handle, FileAccess access);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class for the specified file handle, with the specified read/write permission and `FileStream` instance ownership.</summary>
  /// <param name="handle">A file handle for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="access">A bitwise combination of the enumeration values that sets the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object.</param>
  /// <param name="ownsHandle">`true` if the file handle will be owned by this `FileStream` instance; otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentException">`access` is not a field of `System.IO.FileAccess`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as a disk error, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified file handle, such as when `access` is `Write` or `ReadWrite` and the file handle is set for read-only access.</exception>
  public FileStream(IntPtr handle, FileAccess access, bool ownsHandle);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class for the specified file handle, with the specified read/write permission, `FileStream` instance ownership, and buffer size.</summary>
  /// <param name="handle">A file handle for the file that this `FileStream` object will encapsulate.</param>
  /// <param name="access">A bitwise combination of the enumeration values that sets the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object.</param>
  /// <param name="ownsHandle">`true` if the file handle will be owned by this `FileStream` instance; otherwise, `false`.</param>
  /// <param name="bufferSize">A positive `System.Int32` value greater than 0 indicating the buffer size. The default buffer size is 4096.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as a disk error, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified file handle, such as when `access` is `Write` or `ReadWrite` and the file handle is set for read-only access.</exception>
  public FileStream(IntPtr handle, FileAccess access, bool ownsHandle, int bufferSize);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class for the specified file handle, with the specified read/write permission, `FileStream` instance ownership, buffer size, and synchronous or asynchronous state.</summary>
  /// <param name="handle">A file handle for the file that this `FileStream` object will encapsulate.</param>
  /// <param name="access">A bitwise combination of the enumeration values that sets the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object.</param>
  /// <param name="ownsHandle">`true` if the file handle will be owned by this `FileStream` instance; otherwise, `false`.</param>
  /// <param name="bufferSize">A positive `System.Int32` value greater than 0 indicating the buffer size. The default buffer size is 4096.</param>
  /// <param name="isAsync">`true` if the handle was opened asynchronously (that is, in overlapped I/O mode); otherwise, `false`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`access` is less than `FileAccess.Read` or greater than `FileAccess.ReadWrite` or `bufferSize` is less than or equal to 0.</exception>
  /// <exception cref="T:System.ArgumentException">The handle is invalid.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as a disk error, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified file handle, such as when `access` is `Write` or `ReadWrite` and the file handle is set for read-only access.</exception>
  public FileStream(IntPtr handle, FileAccess access, bool ownsHandle, int bufferSize, bool isAsync);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class with the specified path and creation mode.</summary>
  /// <param name="path">A relative or absolute path for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="mode">One of the enumeration values that determines how to open or create the file.</param>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is an empty string (""), contains only white space, or contains one or more invalid characters. -or- `path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in an NTFS environment.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in a non-NTFS environment.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found, such as when `mode` is `FileMode.Truncate` or `FileMode.Open`, and the file specified by `path` does not exist. The file must already exist in these modes.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`path` specifies a file that is read-only.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as specifying `FileMode.CreateNew` when the file specified by `path` already exists, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` contains an invalid value.</exception>
  public FileStream(string path, FileMode mode);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class with the specified path, creation mode, and read/write permission.</summary>
  /// <param name="path">A relative or absolute path for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="mode">One of the enumeration values that determines how to open or create the file.</param>
  /// <param name="access">A bitwise combination of the enumeration values that determines how the file can be accessed by the `FileStream` object. This also determines the values returned by the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object. `System.IO.FileStream.CanSeek` is `true` if `path` specifies a disk file.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is an empty string (""), contains only white space, or contains one or more invalid characters. -or- `path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in an NTFS environment.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in a non-NTFS environment.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found, such as when `mode` is `FileMode.Truncate` or `FileMode.Open`, and the file specified by `path` does not exist. The file must already exist in these modes.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as specifying `FileMode.CreateNew` when the file specified by `path` already exists, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified `path`, such as when `access` is `Write` or `ReadWrite` and the file or directory is set for read-only access.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` contains an invalid value.</exception>
  public FileStream(string path, FileMode mode, FileAccess access);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class with the specified path, creation mode, read/write permission, and sharing permission.</summary>
  /// <param name="path">A relative or absolute path for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="mode">One of the enumeration values that determines how to open or create the file.</param>
  /// <param name="access">A bitwise combination of the enumeration values that determines how the file can be accessed by the `FileStream` object. This also determines the values returned by the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object. `System.IO.FileStream.CanSeek` is `true` if `path` specifies a disk file.</param>
  /// <param name="share">A bitwise combination of the enumeration values that determines how the file will be shared by processes.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is an empty string (""), contains only white space, or contains one or more invalid characters. -or- `path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in an NTFS environment.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in a non-NTFS environment.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found, such as when `mode` is `FileMode.Truncate` or `FileMode.Open`, and the file specified by `path` does not exist. The file must already exist in these modes.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as specifying `FileMode.CreateNew` when the file specified by `path` already exists, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified `path`, such as when `access` is `Write` or `ReadWrite` and the file or directory is set for read-only access.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`mode` contains an invalid value.</exception>
  public FileStream(string path, FileMode mode, FileAccess access, FileShare share);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class with the specified path, creation mode, read/write and sharing permission, and buffer size.</summary>
  /// <param name="path">A relative or absolute path for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="mode">One of the enumeration values that determines how to open or create the file.</param>
  /// <param name="access">A bitwise combination of the enumeration values that determines how the file can be accessed by the `FileStream` object. This also determines the values returned by the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object. `System.IO.FileStream.CanSeek` is `true` if `path` specifies a disk file.</param>
  /// <param name="share">A bitwise combination of the enumeration values that determines how the file will be shared by processes.</param>
  /// <param name="bufferSize">A positive `System.Int32` value greater than 0 indicating the buffer size. The default buffer size is 4096.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is an empty string (""), contains only white space, or contains one or more invalid characters. -or- `path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in an NTFS environment.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in a non-NTFS environment.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero. -or- `mode`, `access`, or `share` contain an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found, such as when `mode` is `FileMode.Truncate` or `FileMode.Open`, and the file specified by `path` does not exist. The file must already exist in these modes.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as specifying `FileMode.CreateNew` when the file specified by `path` already exists, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified `path`, such as when `access` is `Write` or `ReadWrite` and the file or directory is set for read-only access.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  public FileStream(string path, FileMode mode, FileAccess access, FileShare share, int bufferSize);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class with the specified path, creation mode, read/write and sharing permission, buffer size, and synchronous or asynchronous state.</summary>
  /// <param name="path">A relative or absolute path for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="mode">One of the enumeration values that determines how to open or create the file.</param>
  /// <param name="access">A bitwise combination of the enumeration values that determines how the file can be accessed by the `FileStream` object. This also determines the values returned by the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object. `System.IO.FileStream.CanSeek` is `true` if `path` specifies a disk file.</param>
  /// <param name="share">A bitwise combination of the enumeration values that determines how the file will be shared by processes.</param>
  /// <param name="bufferSize">A positive `System.Int32` value greater than 0 indicating the buffer size. The default buffer size is 4096.</param>
  /// <param name="useAsync">Specifies whether to use asynchronous I/O or synchronous I/O. However, note that the underlying operating system might not support asynchronous I/O, so when specifying `true`, the handle might be opened synchronously depending on the platform. When opened asynchronously, the `System.IO.FileStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` and `System.IO.FileStream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` methods perform better on large reads or writes, but they might be much slower for small reads or writes. If the application is designed to take advantage of asynchronous I/O, set the `useAsync` parameter to `true`. Using asynchronous I/O correctly can speed up applications by as much as a factor of 10, but using it without redesigning the application for asynchronous I/O can decrease performance by as much as a factor of 10.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is an empty string (""), contains only white space, or contains one or more invalid characters. -or- `path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in an NTFS environment.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in a non-NTFS environment.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero. -or- `mode`, `access`, or `share` contain an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found, such as when `mode` is `FileMode.Truncate` or `FileMode.Open`, and the file specified by `path` does not exist. The file must already exist in these modes.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as specifying `FileMode.CreateNew` when the file specified by `path` already exists, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified `path`, such as when `access` is `Write` or `ReadWrite` and the file or directory is set for read-only access.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  public FileStream(string path, FileMode mode, FileAccess access, FileShare share, int bufferSize, bool useAsync);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class with the specified path, creation mode, read/write and sharing permission, the access other FileStreams can have to the same file, the buffer size, and additional file options.</summary>
  /// <param name="path">A relative or absolute path for the file that the current `FileStream` object will encapsulate.</param>
  /// <param name="mode">One of the enumeration values that determines how to open or create the file.</param>
  /// <param name="access">A bitwise combination of the enumeration values that determines how the file can be accessed by the `FileStream` object. This also determines the values returned by the `System.IO.FileStream.CanRead` and `System.IO.FileStream.CanWrite` properties of the `FileStream` object. `System.IO.FileStream.CanSeek` is `true` if `path` specifies a disk file.</param>
  /// <param name="share">A bitwise combination of the enumeration values that determines how the file will be shared by processes.</param>
  /// <param name="bufferSize">A positive `System.Int32` value greater than 0 indicating the buffer size. The default buffer size is 4096.</param>
  /// <param name="options">A bitwise combination of the enumeration values that specifies additional file options.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">.NET Framework and .NET Core versions older than 2.1: `path` is an empty string (""), contains only white space, or contains one or more invalid characters. -or- `path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in an NTFS environment.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` refers to a non-file device, such as "con:", "com1:", "lpt1:", etc. in a non-NTFS environment.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`bufferSize` is negative or zero. -or- `mode`, `access`, or `share` contain an invalid value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found, such as when `mode` is `FileMode.Truncate` or `FileMode.Open`, and the file specified by `path` does not exist. The file must already exist in these modes.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as specifying `FileMode.CreateNew` when the file specified by `path` already exists, occurred. -or- The stream has been closed.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `access` requested is not permitted by the operating system for the specified `path`, such as when `access` is `Write` or `ReadWrite` and the file or directory is set for read-only access. -or- `System.IO.FileOptions.Encrypted` is specified for `options`, but file encryption is not supported on the current platform.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  public FileStream(string path, FileMode mode, FileAccess access, FileShare share, int bufferSize, FileOptions options);

  /// <summary>Initializes a new instance of the `System.IO.FileStream` class with the specified path, creation mode, read/write and sharing permission, buffer size, additional file options, preallocation size, and the access other FileStreams can have to the same file.</summary>
  /// <param name="path">A relative or absolute path for the file that the current `System.IO.FileStream` instance will encapsulate.</param>
  /// <param name="options">An object that describes optional `System.IO.FileStream` parameters to use.</param>
  /// <exception cref="T:System.ArgumentNullException">`path` or `options` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string, contains only white space, or contains one or more invalid characters. -or- `path` refers to a non-file device, such as `CON:`, `COM1:`, or `LPT1:`, in an NTFS environment.</exception>
  /// <exception cref="T:System.NotSupportedException">`path` refers to a non-file device, such as `CON:`, `COM1:`, `LPT1:`, etc. in a non-NTFS environment.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file cannot be found, such as when `System.IO.FileStreamOptions.Mode` is `FileMode.Truncate` or `FileMode.Open`, and the file specified by `path` does not exist. The file must already exist in these modes.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error, such as specifying `FileMode.CreateNew` when the file specified by `path` already exists, occurred. -or- The stream has been closed. -or- The disk was full (when `System.IO.FileStreamOptions.PreallocationSize` was provided and `path` was pointing to a regular file). -or- The file was too large (when `System.IO.FileStreamOptions.PreallocationSize` was provided and `path` was pointing to a regular file).</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.IO.DirectoryNotFoundException">The specified path is invalid, such as being on an unmapped drive.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The `System.IO.FileStreamOptions.Access` requested is not permitted by the operating system for the specified `path`, such as when `System.IO.FileStreamOptions.Access` is `System.IO.FileAccess.Write` or `System.IO.FileAccess.ReadWrite` and the file or directory is set for read-only access. -or- `System.IO.FileOptions.Encrypted` is specified for `System.IO.FileStreamOptions.Options` , but file encryption is not supported on the current platform.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">The specified path, file name, or both exceed the system-defined maximum length.</exception>
  public FileStream(string path, FileStreamOptions options);

  /// <summary>Begins an asynchronous read operation. Consider using `System.IO.FileStream.ReadAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.</summary>
  /// <param name="buffer">The buffer to read data into.</param>
  /// <param name="offset">The byte offset in `array` at which to begin reading.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="callback">The method to be called when the asynchronous read operation is completed.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous read request from other requests.</param>
  /// <exception cref="T:System.ArgumentException">The array length minus `offset` is less than `numBytes`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `numBytes` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An asynchronous read was attempted past the end of the file.</exception>
  /// <returns>An object that references the asynchronous read.</returns>
  public IAsyncResult BeginRead(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Begins an asynchronous write operation. Consider using `System.IO.FileStream.WriteAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.</summary>
  /// <param name="buffer">The buffer containing data to write to the current stream.</param>
  /// <param name="offset">The zero-based byte offset in `array` at which to begin copying bytes to the current stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="callback">The method to be called when the asynchronous write operation is completed.</param>
  /// <param name="state">A user-provided object that distinguishes this particular asynchronous write request from other requests.</param>
  /// <exception cref="T:System.ArgumentException">`array` length minus `offset` is less than `numBytes`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `numBytes` is negative.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>An object that references the asynchronous write.</returns>
  public IAsyncResult BeginWrite(byte[] buffer, int offset, int count, AsyncCallback callback, object state);

  /// <summary>Reads the bytes from the current stream and writes them to another stream, using a specified buffer size. Both streams positions are advanced by the number of bytes copied.</summary>
  /// <param name="destination">The stream to which the contents of the current stream will be copied.</param>
  /// <param name="bufferSize">The size of the buffer. This value must be greater than zero.</param>
  public void CopyTo(Stream destination, int bufferSize);

  /// <summary>Asynchronously reads the bytes from the current file stream and writes them to another stream, using a specified buffer size and cancellation token.</summary>
  /// <param name="destination">The stream to which the contents of the current file stream will be copied.</param>
  /// <param name="bufferSize">The size, in bytes, of the buffer. This value must be greater than zero.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous copy operation.</returns>
  public Task CopyToAsync(Stream destination, int bufferSize, CancellationToken cancellationToken);

  /// <summary>Asynchronously releases the unmanaged resources used by the `System.IO.FileStream`.</summary>
  /// <returns>A task that represents the asynchronous dispose operation.</returns>
  public ValueTask DisposeAsync();

  /// <summary>Waits for the pending asynchronous read operation to complete. (Consider using `System.IO.FileStream.ReadAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="asyncResult">The reference to the pending asynchronous request to wait for.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">This `System.IAsyncResult` object was not created by calling `System.IO.FileStream.BeginRead(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` on this class.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.IO.FileStream.EndRead(System.IAsyncResult)` is called multiple times.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  /// <returns>The number of bytes read from the stream, between 0 and the number of bytes you requested. Streams only return 0 at the end of the stream, otherwise, they should block until at least 1 byte is available.</returns>
  public int EndRead(IAsyncResult asyncResult);

  /// <summary>Ends an asynchronous write operation and blocks until the I/O operation is complete. (Consider using `System.IO.FileStream.WriteAsync(System.Byte[],System.Int32,System.Int32,System.Threading.CancellationToken)` instead.)</summary>
  /// <param name="asyncResult">The pending asynchronous I/O request.</param>
  /// <exception cref="T:System.ArgumentNullException">`asyncResult` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">This `System.IAsyncResult` object was not created by calling `System.IO.Stream.BeginWrite(System.Byte[],System.Int32,System.Int32,System.AsyncCallback,System.Object)` on this class.</exception>
  /// <exception cref="T:System.InvalidOperationException">`System.IO.FileStream.EndWrite(System.IAsyncResult)` is called multiple times.</exception>
  /// <exception cref="T:System.IO.IOException">The stream is closed or an internal error has occurred.</exception>
  public void EndWrite(IAsyncResult asyncResult);

  /// <summary>Clears buffers for this stream and causes any buffered data to be written to the file.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  public void Flush();

  /// <summary>Clears buffers for this stream and causes any buffered data to be written to the file, and also clears all intermediate file buffers.</summary>
  /// <param name="flushToDisk">`true` to flush all intermediate file buffers; otherwise, `false`.</param>
  public void Flush(bool flushToDisk);

  /// <summary>Asynchronously clears all buffers for this stream, causes any buffered data to be written to the file, and monitors cancellation requests.</summary>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous flush operation.</returns>
  public Task FlushAsync(CancellationToken cancellationToken);

  /// <summary>Prevents other processes from reading from or writing to the `System.IO.FileStream`.</summary>
  /// <param name="position">The beginning of the range to lock. The value of this parameter must be equal to or greater than zero (0).</param>
  /// <param name="length">The range to be locked.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` or `length` is negative.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The file is closed.</exception>
  /// <exception cref="T:System.IO.IOException">The process cannot access the file because another process has locked a portion of the file.</exception>
  public void Lock(long position, long length);

  /// <summary>Reads a block of bytes from the stream and writes the data in a given buffer.</summary>
  /// <param name="offset">The byte offset in `array` at which the read bytes will be placed.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` and `count` describe an invalid range in `array`.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The total number of bytes read into the buffer. This might be less than the number of bytes requested if that number of bytes are not currently available, or zero if the end of the stream is reached.</returns>
  public int Read(byte[] buffer, int offset, int count);

  /// <summary>Reads a sequence of bytes from the current file stream and advances the position within the file stream by the number of bytes read.</summary>
  /// <param name="buffer">A region of memory. When this method returns, the contents of this region are replaced by the bytes read from the current file stream.</param>
  /// <returns>The total number of bytes read into the buffer. This can be less than the number of bytes allocated in the buffer if that many bytes are not currently available, or zero (0) if the end of the stream has been reached.</returns>
  public int Read(Span<byte> buffer);

  /// <summary>Asynchronously reads a sequence of bytes from the current file stream and writes them to a byte array beginning at a specified offset, advances the position within the file stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="offset">The byte offset in `buffer` at which to begin writing data from the stream.</param>
  /// <param name="count">The maximum number of bytes to read.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is currently in use by a previous read operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation and wraps the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public Task<int> ReadAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously reads a sequence of bytes from the current file stream and writes them to a memory region, advances the position within the file stream by the number of bytes read, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write the data into.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous read operation and wraps the total number of bytes read into the buffer. The result value can be less than the number of bytes requested if the number of bytes currently available is less than the requested number, or it can be 0 (zero) if the end of the stream has been reached.</returns>
  public ValueTask<int> ReadAsync(Memory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Reads a byte from the file and advances the read position one byte.</summary>
  /// <exception cref="T:System.NotSupportedException">The current stream does not support reading.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The current stream is closed.</exception>
  /// <returns>The byte, cast to an `System.Int32`, or -1 if the end of the stream has been reached.</returns>
  public int ReadByte();

  /// <summary>Sets the current position of this stream to the given value.</summary>
  /// <param name="offset">The point relative to `origin` from which to begin seeking.</param>
  /// <param name="origin">Specifies the beginning, the end, or the current position as a reference point for `offset`, using a value of type `System.IO.SeekOrigin`.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support seeking, such as if the `FileStream` is constructed from a pipe or console output.</exception>
  /// <exception cref="T:System.ArgumentException">Seeking is attempted before the beginning of the stream.</exception>
  /// <exception cref="T:System.ObjectDisposedException">Methods were called after the stream was closed.</exception>
  /// <returns>The new position in the stream.</returns>
  public long Seek(long offset, SeekOrigin origin);

  /// <summary>Sets the length of this stream to the given value.</summary>
  /// <param name="value">The new length of the stream.</param>
  /// <exception cref="T:System.IO.IOException">An I/O error has occurred.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support both writing and seeking.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">Attempted to set the `value` parameter to less than 0.</exception>
  public void SetLength(long value);

  /// <summary>Allows access by other processes to all or part of a file that was previously locked.</summary>
  /// <param name="position">The beginning of the range to unlock.</param>
  /// <param name="length">The range to be unlocked.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`position` or `length` is negative.</exception>
  public void Unlock(long position, long length);

  /// <summary>Writes a block of bytes to the file stream.</summary>
  /// <param name="offset">The zero-based byte offset in `array` from which to begin copying bytes to the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <exception cref="T:System.ArgumentNullException">`array` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`offset` and `count` describe an invalid range in `array`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred. -or- Another thread may have caused an unexpected change in the position of the operating system's file handle. -or- .NET 8 and later versions: The underlying pipe is closed or disconnected.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The current stream instance does not support writing.</exception>
  public void Write(byte[] buffer, int offset, int count);

  /// <summary>Writes a sequence of bytes from a read-only span to the current file stream and advances the current position within this file stream by the number of bytes written.</summary>
  /// <param name="buffer">A region of memory. This method copies the contents of this region to the current file stream.</param>
  /// <exception cref="T:System.IO.IOException">.NET 8 and later versions: The underlying pipe is closed or disconnected.</exception>
  public void Write(ReadOnlySpan<byte> buffer);

  /// <summary>Asynchronously writes a sequence of bytes to the current stream, advances the current position within this stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The buffer to write data from.</param>
  /// <param name="offset">The zero-based byte offset in `buffer` from which to begin copying bytes to the stream.</param>
  /// <param name="count">The maximum number of bytes to write.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests.</param>
  /// <exception cref="T:System.ArgumentNullException">`buffer` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `count` is negative.</exception>
  /// <exception cref="T:System.ArgumentException">The sum of `offset` and `count` is larger than the buffer length.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.ObjectDisposedException">The stream has been disposed.</exception>
  /// <exception cref="T:System.InvalidOperationException">The stream is currently in use by a previous write operation.</exception>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public Task WriteAsync(byte[] buffer, int offset, int count, CancellationToken cancellationToken);

  /// <summary>Asynchronously writes a sequence of bytes from a memory region to the current file stream, advances the current position within this file stream by the number of bytes written, and monitors cancellation requests.</summary>
  /// <param name="buffer">The region of memory to write data from.</param>
  /// <param name="cancellationToken">The token to monitor for cancellation requests. The default value is `System.Threading.CancellationToken.None`.</param>
  /// <exception cref="T:System.OperationCanceledException">The cancellation token was canceled. This exception is stored into the returned task.</exception>
  /// <returns>A task that represents the asynchronous write operation.</returns>
  public ValueTask WriteAsync(ReadOnlyMemory<byte> buffer, CancellationToken cancellationToken = default);

  /// <summary>Writes a byte to the current position in the file stream.</summary>
  /// <param name="value">A byte to write to the stream.</param>
  /// <exception cref="T:System.ObjectDisposedException">The stream is closed.</exception>
  /// <exception cref="T:System.NotSupportedException">The stream does not support writing.</exception>
  /// <exception cref="T:System.IO.IOException">.NET 8 and later versions: The underlying pipe is closed or disconnected.</exception>
  public void WriteByte(byte value);
}
