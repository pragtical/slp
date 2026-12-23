using System.IO.Compression;

/// <summary>Use `ZstandardCompressionOptions` from `System.IO.Compression.ZstandardCompressionOptions`.</summary>
public class ZstandardCompressionOptions {

  /// <summary>Access the `bool` property `ZstandardCompressionOptions.AppendChecksum`.</summary>
  public bool AppendChecksum { get; set; }

  /// <summary>Access the `int` property `ZstandardCompressionOptions.DefaultQuality`.</summary>
  public static int DefaultQuality { get; }

  /// <summary>Access the `int` property `ZstandardCompressionOptions.DefaultWindowLog2`.</summary>
  public static int DefaultWindowLog2 { get; }

  /// <summary>Access the `ZstandardDictionary` property `ZstandardCompressionOptions.Dictionary`.</summary>
  public ZstandardDictionary Dictionary { get; set; }

  /// <summary>Access the `bool` property `ZstandardCompressionOptions.EnableLongDistanceMatching`.</summary>
  public bool EnableLongDistanceMatching { get; set; }

  /// <summary>Access the `int` property `ZstandardCompressionOptions.MaxQuality`.</summary>
  public static int MaxQuality { get; }

  /// <summary>Access the `int` property `ZstandardCompressionOptions.MaxWindowLog2`.</summary>
  public static int MaxWindowLog2 { get; }

  /// <summary>Access the `int` property `ZstandardCompressionOptions.MinQuality`.</summary>
  public static int MinQuality { get; }

  /// <summary>Access the `int` property `ZstandardCompressionOptions.MinWindowLog2`.</summary>
  public static int MinWindowLog2 { get; }

  /// <summary>Access the `int` property `ZstandardCompressionOptions.Quality`.</summary>
  public int Quality { get; set; }

  /// <summary>Access the `int` property `ZstandardCompressionOptions.TargetBlockSize`.</summary>
  public int TargetBlockSize { get; set; }

  /// <summary>Access the `int` property `ZstandardCompressionOptions.WindowLog2`.</summary>
  public int WindowLog2 { get; set; }

  /// <summary>Call `new ZstandardCompressionOptions()`.</summary>
  public ZstandardCompressionOptions();
}
