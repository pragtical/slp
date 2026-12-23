using System.IO.Compression;

/// <summary>Use `ZipFileCreationOptions` from `System.IO.Compression.ZipFileCreationOptions`.</summary>
public class ZipFileCreationOptions {

  /// <summary>Access the `CompressionLevel` property `ZipFileCreationOptions.CompressionLevel`.</summary>
  public CompressionLevel CompressionLevel { get; set; }

  /// <summary>Access the `ZipEncryptionMethod` property `ZipFileCreationOptions.EncryptionMethod`.</summary>
  public ZipEncryptionMethod EncryptionMethod { get; set; }

  /// <summary>Access the `Encoding` property `ZipFileCreationOptions.EntryNameEncoding`.</summary>
  public Encoding EntryNameEncoding { get; set; }

  /// <summary>Access the `bool` property `ZipFileCreationOptions.IncludeBaseDirectory`.</summary>
  public bool IncludeBaseDirectory { get; set; }

  /// <summary>Access the `ReadOnlyMemory&lt;char&gt;` property `ZipFileCreationOptions.Password`.</summary>
  public ReadOnlyMemory<char> Password { get; set; }

  /// <summary>Call `new ZipFileCreationOptions()`.</summary>
  public ZipFileCreationOptions();
}
