using System.Formats.Asn1;

/// <summary>Specifies the encoding ruleset for an `System.Formats.Asn1.AsnReader` or `System.Formats.Asn1.AsnWriter`.</summary>
public enum AsnEncodingRules {

  /// <summary>ITU-T X.690 Basic Encoding Rules.</summary>
  BER,

  /// <summary>ITU-T X.690 Canonical Encoding Rules.</summary>
  CER,

  /// <summary>ITU-T X.690 Distinguished Encoding Rules.</summary>
  DER,
}
