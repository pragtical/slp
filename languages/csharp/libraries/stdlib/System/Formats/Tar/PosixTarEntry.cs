using System.Formats.Tar;

/// <summary>Defines the core behavior of a tar entry from an archive of a format that is based on the POSIX IEEE P1003.1 standard from 1988. This includes the formats `System.Formats.Tar.TarEntryFormat.Ustar` (represented by the `System.Formats.Tar.UstarTarEntry` class), `System.Formats.Tar.TarEntryFormat.Pax` (represented by the `System.Formats.Tar.PaxTarEntry` class), and `System.Formats.Tar.TarEntryFormat.Gnu` (represented by the `System.Formats.Tar.GnuTarEntry` class).</summary>
public class PosixTarEntry : TarEntry {

  /// <summary>Gets or sets the device's major number. When the current entry represents a character device or a block device, the major number identifies the driver associated with the device.</summary>
  /// <exception cref="T:System.InvalidOperationException">The entry does not represent a block device or a character device.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value is negative, or larger than 2097151.</exception>
  public int DeviceMajor { get; set; }

  /// <summary>Gets or sets the device's minor number. When the current entry represents a character device or a block device, the minor number is used by the driver to distinguish individual devices it controls.</summary>
  /// <exception cref="T:System.InvalidOperationException">The entry does not represent a block device or a character device.</exception>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The value is negative, or larger than 2097151.</exception>
  public int DeviceMinor { get; set; }

  /// <summary>Gets or sets the name of the group that owns this entry.</summary>
  /// <exception cref="T:System.ArgumentNullException">The group name is `null`.</exception>
  public string GroupName { get; set; }

  /// <summary>Gets or sets the name of the user that owns this entry.</summary>
  /// <exception cref="T:System.ArgumentNullException">The user name is `null`.</exception>
  public string UserName { get; set; }
}
