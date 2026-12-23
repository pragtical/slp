using System.Formats.Asn1;

/// <summary>Specifies options that modify the behavior of an `System.Formats.Asn1.AsnReader`.</summary>
public struct AsnReaderOptions {

  /// <summary>Gets or sets a value that indicates whether the reader should bypass sort ordering on a Set or Set-Of value.</summary>
  public bool SkipSetSortOrderVerification { get; set; }

  /// <summary>Gets or sets the largest year to represent with a UtcTime value.</summary>
  public int UtcTimeTwoDigitYearMax { get; set; }
}
