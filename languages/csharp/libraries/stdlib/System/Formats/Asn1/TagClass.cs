using System.Formats.Asn1;

/// <summary>Specifies the tag class for a particular ASN.1 tag.</summary>
public enum TagClass {

  /// <summary>The Universal tag class.</summary>
  Universal,

  /// <summary>The Application tag class.</summary>
  Application,

  /// <summary>The Context-Specific tag class.</summary>
  ContextSpecific,

  /// <summary>The Private tag class.</summary>
  Private,
}
