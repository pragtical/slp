using System.IO.Compression;

/// <summary>Use `ZipExtractionOptions` from `System.IO.Compression.ZipExtractionOptions`.</summary>
public class ZipExtractionOptions {

  /// <summary>Access the `Encoding` property `ZipExtractionOptions.EntryNameEncoding`.</summary>
  public Encoding EntryNameEncoding { get; set; }

  /// <summary>Access the `bool` property `ZipExtractionOptions.OverwriteFiles`.</summary>
  public bool OverwriteFiles { get; set; }

  /// <summary>Access the `ReadOnlyMemory&lt;char&gt;` property `ZipExtractionOptions.Password`.</summary>
  public ReadOnlyMemory<char> Password { get; set; }

  /// <summary>Call `new ZipExtractionOptions()`.</summary>
  public ZipExtractionOptions();
}
