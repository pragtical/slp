using System.Formats.Tar;

/// <summary>Use `TarWriterOptions` from `System.Formats.Tar.TarWriterOptions`.</summary>
public class TarWriterOptions {

  /// <summary>Access the `TarEntryFormat` property `TarWriterOptions.Format`.</summary>
  public TarEntryFormat Format { get; set; }

  /// <summary>Access the `TarHardLinkMode` property `TarWriterOptions.HardLinkMode`.</summary>
  public TarHardLinkMode HardLinkMode { get; set; }

  /// <summary>Call `new TarWriterOptions()`.</summary>
  public TarWriterOptions();
}
