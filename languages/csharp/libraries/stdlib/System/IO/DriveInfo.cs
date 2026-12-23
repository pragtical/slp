using System.IO;

/// <summary>Provides access to information on a drive.</summary>
public class DriveInfo {

  /// <summary>Indicates the amount of available free space on a drive, in bytes.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the drive information is denied.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred (for example, a disk error or a drive was not ready).</exception>
  /// <returns>The amount of free space available on the drive, in bytes.</returns>
  public long AvailableFreeSpace { get; }

  /// <summary>Gets the name of the file system, such as NTFS or FAT32.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the drive information is denied.</exception>
  /// <exception cref="T:System.IO.DriveNotFoundException">The drive does not exist or is not mapped.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred (for example, a disk error or a drive was not ready).</exception>
  /// <returns>The name of the file system on the specified drive.</returns>
  public string DriveFormat { get; }

  /// <summary>Gets the drive type, such as CD-ROM, removable, network, or fixed.</summary>
  /// <returns>One of the enumeration values that specifies a drive type.</returns>
  public DriveType DriveType { get; }

  /// <summary>Gets a value that indicates whether a drive is ready.</summary>
  /// <returns>`true` if the drive is ready; `false` if the drive is not ready.</returns>
  public bool IsReady { get; }

  /// <summary>Gets the name of a drive, such as C:\.</summary>
  /// <returns>The name of the drive.</returns>
  public string Name { get; }

  /// <summary>Gets the root directory of a drive.</summary>
  /// <returns>An object that contains the root directory of the drive.</returns>
  public DirectoryInfo RootDirectory { get; }

  /// <summary>Gets the total amount of free space available on a drive, in bytes.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the drive information is denied.</exception>
  /// <exception cref="T:System.IO.DriveNotFoundException">The drive is not mapped or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred (for example, a disk error or a drive was not ready).</exception>
  /// <returns>The total free space available on a drive, in bytes.</returns>
  public long TotalFreeSpace { get; }

  /// <summary>Gets the total size of storage space on a drive, in bytes.</summary>
  /// <exception cref="T:System.UnauthorizedAccessException">Access to the drive information is denied.</exception>
  /// <exception cref="T:System.IO.DriveNotFoundException">The drive is not mapped or does not exist.</exception>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred (for example, a disk error or a drive was not ready).</exception>
  /// <returns>The total size of the drive, in bytes.</returns>
  public long TotalSize { get; }

  /// <summary>Gets or sets the volume label of a drive.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred (for example, a disk error or a drive was not ready).</exception>
  /// <exception cref="T:System.IO.DriveNotFoundException">The drive is not mapped or does not exist.</exception>
  /// <exception cref="T:System.Security.SecurityException">The caller does not have the required permission.</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The volume label is being set on a network or CD-ROM drive. -or- Access to the drive information is denied.</exception>
  /// <returns>The volume label.</returns>
  public string VolumeLabel { get; set; }

  /// <summary>Creates a new instance of the `System.IO.DriveInfo` class.</summary>
  /// <param name="driveName">A valid drive letter or fully qualified path.</param>
  /// <exception cref="T:System.ArgumentNullException">The drive letter cannot be `null`.</exception>
  /// <exception cref="T:System.ArgumentException">`driveName` does not refer to a valid drive.</exception>
  public DriveInfo(string driveName);

  /// <summary>Retrieves the drive names of all logical drives on a computer.</summary>
  /// <exception cref="T:System.IO.IOException">An I/O error occurred (for example, a disk error or a drive was not ready).</exception>
  /// <exception cref="T:System.UnauthorizedAccessException">The caller does not have the required permission.</exception>
  /// <returns>An array of type `System.IO.DriveInfo` that represents the logical drives on a computer.</returns>
  public static DriveInfo[] GetDrives();

  /// <summary>Returns a drive name as a string.</summary>
  /// <returns>The name of the drive.</returns>
  public string ToString();
}
