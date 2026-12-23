using System.IO.MemoryMappedFiles;

/// <summary>Represents a memory-mapped file.</summary>
public class MemoryMappedFile {

  /// <summary>Gets the file handle of a memory-mapped file.</summary>
  /// <returns>The handle to the memory-mapped file.</returns>
  public SafeMemoryMappedFileHandle SafeMemoryMappedFileHandle { get; }

  /// <summary>Creates a memory-mapped file from an existing file with the specified access mode, name, inheritability, and capacity.</summary>
  /// <param name="fileStream">The file stream of the existing file.</param>
  /// <param name="mapName">A name to assign to the memory-mapped file, or `null` for a `System.IO.MemoryMappedFiles.MemoryMappedFile` that you do not intend to share across processes.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file. Specify 0 to set the capacity to the size of `filestream`.</param>
  /// <param name="access">One of the enumeration values that specifies the type of access allowed to the memory-mapped file. This parameter can't be set to `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write`.</param>
  /// <param name="inheritability">One of the enumeration values that specifies whether a handle to the memory-mapped file can be inherited by a child process. The default is `System.IO.HandleInheritability.None`.</param>
  /// <param name="leaveOpen">A value that indicates whether to close the source file stream when the `System.IO.MemoryMappedFiles.MemoryMappedFile` is disposed.</param>
  /// <exception cref="T:System.ArgumentException">`mapName` is `null` or an empty string. -or- `capacity` and the length of the file are zero. -or- `access` is set to `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write` or `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write` enumeration value, which is not allowed. -or- `access` is set to `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Read` and `capacity` is larger than the length of `filestream`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`fileStream` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero. -or- `capacity` is less than the file size. -or- `access` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileAccess` enumeration value. -or- `inheritability` is not a valid `System.IO.HandleInheritability` enumeration value.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile CreateFromFile(FileStream fileStream, string mapName, long capacity, MemoryMappedFileAccess access, HandleInheritability inheritability, bool leaveOpen);

  /// <summary>Creates a memory-mapped file from an existing file using a `Microsoft.Win32.SafeHandles.SafeFileHandle` and the specified access mode, name, inheritability, and capacity.</summary>
  /// <param name="fileHandle">The `Microsoft.Win32.SafeHandles.SafeFileHandle` to the existing file. Caller is responsible for disposing `fileHandle` when `leaveOpen` is `true` (otherwise, automatically disposed by the `System.IO.MemoryMappedFiles.MemoryMappedFile`).</param>
  /// <param name="mapName">A name to assign to the memory-mapped file, or `null` for a `System.IO.MemoryMappedFiles.MemoryMappedFile` that you do not intend to share across processes.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file. Specify 0 to set the capacity to the size of the file.</param>
  /// <param name="access">One of the enumeration values that specifies the type of access allowed to the memory-mapped file. This parameter can't be set to `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write`.</param>
  /// <param name="inheritability">One of the enumeration values that specifies whether a handle to the memory-mapped file can be inherited by a child process. The default is `System.IO.HandleInheritability.None`.</param>
  /// <param name="leaveOpen">A value that indicates whether to close the source file handle when the `System.IO.MemoryMappedFiles.MemoryMappedFile` is disposed.</param>
  /// <exception cref="T:System.ArgumentException">`mapName` is `null` or an empty string. -or- `capacity` and the length of the file are zero. -or- `access` is set to `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write`, which is not allowed. -or- `access` is set to `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Read` and `capacity` is larger than the length of the file.</exception>
  /// <exception cref="T:System.ArgumentNullException">`fileHandle` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than zero. -or- `capacity` is less than the file size. -or- `access` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileAccess` enumeration value. -or- `inheritability` is not a valid `System.IO.HandleInheritability` enumeration value.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile CreateFromFile(SafeFileHandle fileHandle, string mapName, long capacity, MemoryMappedFileAccess access, HandleInheritability inheritability, bool leaveOpen);

  /// <summary>Creates a memory-mapped file from a file on disk.</summary>
  /// <param name="path">The path to file to map.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string, contains only white space, or has one or more invalid characters, as defined by the `System.IO.Path.GetInvalidFileNameChars` method. -or- `path` refers to an invalid device.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the maximum length defined by the operating system.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permissions for the file.</exception>
  /// <returns>A memory-mapped file.</returns>
  public static MemoryMappedFile CreateFromFile(string path);

  /// <summary>Creates a memory-mapped file that has the specified access mode from a file on disk.</summary>
  /// <param name="path">The path to the file to map.</param>
  /// <param name="mode">Access mode; must be `System.IO.FileMode.Open`.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string, contains only white space, or has one or more invalid characters, as defined by the `System.IO.Path.GetInvalidFileNameChars` method. -or- `path` refers to an invalid device. -or- `mode` is `System.IO.FileMode.Append`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`mode` is `System.IO.FileMode.Create`, `System.IO.FileMode.CreateNew`, or `System.IO.FileMode.Truncate`. -or- `mode` is `System.IO.FileMode.OpenOrCreate` and the file on disk does not exist. -or- An I/O error occurred.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the maximum length defined by the operating system.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permissions for the file.</exception>
  /// <returns>A memory-mapped file that has the specified access mode.</returns>
  public static MemoryMappedFile CreateFromFile(string path, FileMode mode);

  /// <summary>Creates a memory-mapped file that has the specified access mode and name from a file on disk.</summary>
  /// <param name="path">The path to the file to map.</param>
  /// <param name="mode">Access mode; must be `System.IO.FileMode.Open`.</param>
  /// <param name="mapName">A name to assign to the memory-mapped file, or `null` for a `System.IO.MemoryMappedFiles.MemoryMappedFile` that you do not intend to share across processes.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string, contains only white space, or has one or more invalid characters, as defined by the `System.IO.Path.GetInvalidFileNameChars` method. -or- `path` refers to an invalid device. -or- `mapName` is an empty string. -or- `mode` is `System.IO.FileMode.Append`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.IO.IOException">`mode` is `System.IO.FileMode.Create`, `System.IO.FileMode.CreateNew`, or `System.IO.FileMode.Truncate`. -or- `mode` is `System.IO.FileMode.OpenOrCreate` and the file on disk does not exist. -or- An I/O error occurred.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the maximum length defined by the operating system.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permissions for the file.</exception>
  /// <returns>A memory-mapped file that has the specified name and access mode.</returns>
  public static MemoryMappedFile CreateFromFile(string path, FileMode mode, string mapName);

  /// <summary>Creates a memory-mapped file that has the specified access mode, name, and capacity from a file on disk.</summary>
  /// <param name="path">The path to the file to map.</param>
  /// <param name="mode">Access mode; can be any of the `System.IO.FileMode` enumeration values except `System.IO.FileMode.Append`.</param>
  /// <param name="mapName">A name to assign to the memory-mapped file, or `null` for a `System.IO.MemoryMappedFiles.MemoryMappedFile` that you do not intend to share across processes.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file. Specify 0 to set the capacity to the size of the file on disk.</param>
  /// <exception cref="T:System.ArgumentException">`path` is an empty string, contains only white space, or has one or more invalid characters, as defined by the `System.IO.Path.GetInvalidFileNameChars` method. -or- `path` refers to an invalid device. -or- `mapName` is an empty string. -or- `mode` is `System.IO.FileMode.Append`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is greater than the size of the logical address space. -or- `capacity` is less than zero. -or- `capacity` is less than the file size (but not zero). -or- `capacity` is zero, and the size of the file on disk is also zero.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the maximum length defined by the operating system.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permissions for the file.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile CreateFromFile(string path, FileMode mode, string mapName, long capacity);

  /// <summary>Creates a memory-mapped file that has the specified access mode, name, capacity, and access type from a file on disk.</summary>
  /// <param name="path">The path to the file to map.</param>
  /// <param name="mode">Access mode; can be any of the `System.IO.FileMode` enumeration values except `System.IO.FileMode.Append`.</param>
  /// <param name="mapName">A name to assign to the memory-mapped file, or `null` for a `System.IO.MemoryMappedFiles.MemoryMappedFile` that you do not intend to share across processes.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file. Specify 0 to set the capacity to the size of the file on disk.</param>
  /// <param name="access">One of the enumeration values that specifies the type of access allowed to the memory-mapped file.</param>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string. -or- `access` is not an allowed value. -or- `path` specifies an empty file. -or- `access` is specified as `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Read` and capacity is greater than the size of the file indicated by `path`. -or- `mode` is `System.IO.FileMode.Append`.</exception>
  /// <exception cref="T:System.ArgumentNullException">`path` is `null`.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is greater than the size of the logical address space. -or- `capacity` is less than zero. -or- `capacity` is less than the file size (but not zero). -or- `capacity` is zero, and the size of the file on disk is also zero. -or- `access` is not a defined `System.IO.MemoryMappedFiles.MemoryMappedFileAccess` value. -or- The size of the file indicated by `path` is greater than `capacity`.</exception>
  /// <exception cref="T:System.IO.IOException">-or- An I/O error occurred.</exception>
  /// <exception cref="T:System.IO.PathTooLongException">`path` exceeds the maximum length defined by the operating system.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permissions for the file.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile CreateFromFile(string path, FileMode mode, string mapName, long capacity, MemoryMappedFileAccess access);

  /// <summary>Creates a memory-mapped file that has the specified capacity in system memory.</summary>
  /// <param name="mapName">A name to assign to the memory-mapped file, or `null` for a `System.IO.MemoryMappedFiles.MemoryMappedFile` that you do not intend to share across processes.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file.</param>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than or equal to zero.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: Calls to the `CreateNew` method with a named memory mapped file (that is, a non-null `mapName`) are supported on Windows operating systems only.</exception>
  /// <returns>A memory-mapped file that has the specified name and capacity.</returns>
  public static MemoryMappedFile CreateNew(string mapName, long capacity);

  /// <summary>Creates a memory-mapped file that has the specified capacity and access type in system memory.</summary>
  /// <param name="mapName">A name to assign to the memory-mapped file, or `null` for a `System.IO.MemoryMappedFiles.MemoryMappedFile` that you do not intend to share across processes.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file.</param>
  /// <param name="access">One of the enumeration values that specifies the type of access allowed to the memory-mapped file. The default is `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.ReadWrite`.</param>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string. -or- `access` is set to write-only with the `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write` enumeration value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than or equal to zero. -or- `access` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileAccess` enumeration value.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: Calls to the `CreateNew` method with a named memory mapped file (that is, a non-null `mapName`) are supported on Windows operating systems only.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile CreateNew(string mapName, long capacity, MemoryMappedFileAccess access);

  /// <summary>Creates a memory-mapped file that has the specified name, capacity, access type, memory allocation options and inheritability.</summary>
  /// <param name="mapName">A name to assign to the memory-mapped file, or `null` for a `System.IO.MemoryMappedFiles.MemoryMappedFile` that you do not intend to share across processes.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file.</param>
  /// <param name="access">One of the enumeration values that specifies the type of access allowed to the memory-mapped file. The default is `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.ReadWrite`.</param>
  /// <param name="options">A bitwise combination of enumeration values that specifies memory allocation options for the memory-mapped file.</param>
  /// <param name="inheritability">A value that specifies whether a handle to the memory-mapped file can be inherited by a child process. The default is `System.IO.HandleInheritability.None`.</param>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string. -or- `access` is set to write-only with the `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write` enumeration value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is less than or equal to zero. -or- `access` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileAccess` enumeration value. -or- `inheritability` is not a valid `System.IO.HandleInheritability` value.</exception>
  /// <exception cref="T:System.PlatformNotSupportedException">.NET Core and .NET 5+ only: Calls to the `CreateNew` method with a named memory mapped file (that is, a non-null `mapName`) are supported on Windows operating systems only.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile CreateNew(string mapName, long capacity, MemoryMappedFileAccess access, MemoryMappedFileOptions options, HandleInheritability inheritability);

  /// <summary>Creates or opens a memory-mapped file that has the specified name and capacity in system memory.</summary>
  /// <param name="mapName">The name of the memory-mapped file.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file.</param>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is greater than the size of the logical address space. -or- `capacity` is less than or equal to zero.</exception>
  /// <returns>A memory-mapped file that has the specified name and size.</returns>
  public static MemoryMappedFile CreateOrOpen(string mapName, long capacity);

  /// <summary>Creates or opens a memory-mapped file that has the specified name, capacity and access type in system memory.</summary>
  /// <param name="mapName">The name of the memory-mapped file.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file.</param>
  /// <param name="access">One of the enumeration values that specifies the type of access allowed to the memory-mapped file. The default is `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.ReadWrite`.</param>
  /// <exception cref="T:System.ArgumentNullException">`mapName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string. -or- `access` is set to write-only with the `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write` enumeration value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is greater than the size of the logical address space. -or- `capacity` is less than or equal to zero. -or- `access` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileAccess` enumeration value.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The operating system denied the specified access to the file; for example, access is set to `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write` or `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.ReadWrite`, but the file or directory is read-only.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile CreateOrOpen(string mapName, long capacity, MemoryMappedFileAccess access);

  /// <summary>Creates a new empty memory mapped file or opens an existing memory mapped file if one exists with the same name. If opening an existing file, the capacity, options, and memory arguments will be ignored.</summary>
  /// <param name="mapName">The name of the memory-mapped file.</param>
  /// <param name="capacity">The maximum size, in bytes, to allocate to the memory-mapped file.</param>
  /// <param name="access">One of the enumeration values that specifies the type of access allowed to the memory-mapped file. The default is `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.ReadWrite`.</param>
  /// <param name="options">A bitwise combination of values that indicate the memory allocation options to apply to the file.</param>
  /// <param name="inheritability">A value that specifies whether a handle to the memory-mapped file can be inherited by a child process. The default is `System.IO.HandleInheritability.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`mapName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string. -or- `access` is set to write-only with the `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write` enumeration value.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`capacity` is greater than the size of the logical address space. -or- `capacity` is less than or equal to zero. -or- `access` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileAccess` enumeration value. -or- `inheritability` is not a valid `System.IO.HandleInheritability` enumeration value.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The operating system denied the specified access to the file; for example, access is set to `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.Write` or `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.ReadWrite`, but the file or directory is read-only.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile CreateOrOpen(string mapName, long capacity, MemoryMappedFileAccess access, MemoryMappedFileOptions options, HandleInheritability inheritability);

  /// <summary>Creates a `System.IO.MemoryMappedFiles.MemoryMappedViewAccessor` that maps to a view of the memory-mapped file.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the memory-mapped file is unauthorized.</exception>
  /// <returns>A randomly accessible block of memory.</returns>
  public MemoryMappedViewAccessor CreateViewAccessor();

  /// <summary>Creates a `System.IO.MemoryMappedFiles.MemoryMappedViewAccessor` that maps to a view of the memory-mapped file, and that has the specified offset and size.</summary>
  /// <param name="offset">The byte at which to start the view.</param>
  /// <param name="size">The size of the view. Specify 0 (zero) to create a view that starts at `offset` and ends approximately at the end of the memory-mapped file.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `size` is a negative value. -or- `size` is greater than the logical address space.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the memory-mapped file is unauthorized.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A randomly accessible block of memory.</returns>
  public MemoryMappedViewAccessor CreateViewAccessor(long offset, long size);

  /// <summary>Creates a `System.IO.MemoryMappedFiles.MemoryMappedViewAccessor` that maps to a view of the memory-mapped file, and that has the specified offset, size, and access restrictions.</summary>
  /// <param name="offset">The byte at which to start the view.</param>
  /// <param name="size">The size of the view. Specify 0 (zero) to create a view that starts at `offset` and ends approximately at the end of the memory-mapped file.</param>
  /// <param name="access">One of the enumeration values that specifies the type of access allowed to the memory-mapped file. The default is `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.ReadWrite`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `size` is a negative value. -or- `size` is greater than the logical address space.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`access` is invalid for the memory-mapped file.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred.</exception>
  /// <returns>A randomly accessible block of memory.</returns>
  public MemoryMappedViewAccessor CreateViewAccessor(long offset, long size, MemoryMappedFileAccess access);

  /// <summary>Creates a stream that maps to a view of the memory-mapped file.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the memory-mapped file is unauthorized.</exception>
  /// <returns>A stream of memory.</returns>
  public MemoryMappedViewStream CreateViewStream();

  /// <summary>Creates a stream that maps to a view of the memory-mapped file, and that has the specified offset and size.</summary>
  /// <param name="offset">The byte at which to start the view.</param>
  /// <param name="size">The size of the view. Specify 0 (zero) to create a view that starts at `offset` and ends approximately at the end of the memory-mapped file.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `size` is a negative value. -or- `size` is greater than the logical address space.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the memory-mapped file is unauthorized.</exception>
  /// <exception cref="T:System.IO.IOException">`size` is greater than the total virtual memory.</exception>
  /// <returns>A stream of memory that has the specified offset and size.</returns>
  public MemoryMappedViewStream CreateViewStream(long offset, long size);

  /// <summary>Creates a stream that maps to a view of the memory-mapped file, and that has the specified offset, size, and access type.</summary>
  /// <param name="offset">The byte at which to start the view.</param>
  /// <param name="size">The size of the view. Specify 0 (zero) to create a view that starts at `offset` and ends approximately at the end of the memory-mapped file.</param>
  /// <param name="access">One of the enumeration values that specifies the type of access allowed to the memory-mapped file. The default is `System.IO.MemoryMappedFiles.MemoryMappedFileAccess.ReadWrite`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`offset` or `size` is a negative value. -or- `size` is greater than the logical address space. -or- `access` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileAccess` enumeration value.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">`access` is invalid for the memory-mapped file.</exception>
  /// <exception cref="T:System.IO.IOException">`size` is greater than the total virtual memory. -or- `access` is invalid for the memory-mapped file.</exception>
  /// <returns>A stream of memory that has the specified characteristics.</returns>
  public MemoryMappedViewStream CreateViewStream(long offset, long size, MemoryMappedFileAccess access);

  /// <summary>Releases all resources used by the `System.IO.MemoryMappedFiles.MemoryMappedFile`.</summary>
  public void Dispose();

  /// <summary>Opens an existing memory-mapped file that has the specified name in system memory.</summary>
  /// <param name="mapName">The name of the memory-mapped file.</param>
  /// <exception cref="T:System.ArgumentNullException">`mapName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified for `mapName` does not exist.</exception>
  /// <returns>A memory-mapped file that has the specified name.</returns>
  public static MemoryMappedFile OpenExisting(string mapName);

  /// <summary>Opens an existing memory-mapped file that has the specified name and access rights in system memory.</summary>
  /// <param name="mapName">The name of the memory-mapped file to open.</param>
  /// <param name="desiredAccessRights">One of the enumeration values that specifies the access rights to apply to the memory-mapped file.</param>
  /// <exception cref="T:System.ArgumentNullException">`mapName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`desiredAccessRights` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileRights` enumeration value.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified for `mapName` does not exist.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile OpenExisting(string mapName, MemoryMappedFileRights desiredAccessRights);

  /// <summary>Opens an existing memory-mapped file that has the specified name, access rights, and inheritability in system memory.</summary>
  /// <param name="mapName">The name of the memory-mapped file to open.</param>
  /// <param name="desiredAccessRights">One of the enumeration values that specifies the access rights to apply to the memory-mapped file.</param>
  /// <param name="inheritability">One of the enumeration values that specifies whether a handle to the memory-mapped file can be inherited by a child process. The default is `System.IO.HandleInheritability.None`.</param>
  /// <exception cref="T:System.ArgumentNullException">`mapName` is `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`mapName` is an empty string.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`desiredAccessRights` is not a valid `System.IO.MemoryMappedFiles.MemoryMappedFileRights` enumeration value. -or- `inheritability` is not a valid `System.IO.HandleInheritability` enumeration value.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The requested access is invalid for the memory-mapped file.</exception>
  /// <exception cref="T:System.IO.FileNotFoundException">The file specified for `mapName` does not exist.</exception>
  /// <returns>A memory-mapped file that has the specified characteristics.</returns>
  public static MemoryMappedFile OpenExisting(string mapName, MemoryMappedFileRights desiredAccessRights, HandleInheritability inheritability);
}
