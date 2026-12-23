using System.Formats.Asn1;

/// <summary>Specifies tag assignments for the UNIVERSAL class in ITU-T X.680.</summary>
public enum UniversalTagNumber {

  /// <summary>The reserved identifier for the End-of-Contents marker in an indefinite length encoding.</summary>
  EndOfContents,

  /// <summary>The universal class tag value for Boolean.</summary>
  Boolean,

  /// <summary>The universal class tag value for Integer.</summary>
  Integer,

  /// <summary>The universal class tag value for Bit String.</summary>
  BitString,

  /// <summary>The universal class tag value for Octet String.</summary>
  OctetString,

  /// <summary>The universal class tag value for Null.</summary>
  Null,

  /// <summary>The universal class tag value for Object Identifier.</summary>
  ObjectIdentifier,

  /// <summary>The universal class tag value for Object Descriptor.</summary>
  ObjectDescriptor,

  /// <summary>The universal class tag value for External.</summary>
  External,

  /// <summary>The universal class tag value for Instance-Of.</summary>
  InstanceOf,

  /// <summary>The universal class tag value for Real.</summary>
  Real,

  /// <summary>The universal class tag value for Enumerated.</summary>
  Enumerated,

  /// <summary>The universal class tag value for Embedded-PDV.</summary>
  Embedded,

  /// <summary>The universal class tag value for UTF8String.</summary>
  UTF8String,

  /// <summary>The universal class tag value for Relative Object Identifier.</summary>
  RelativeObjectIdentifier,

  /// <summary>The universal class tag value for Time.</summary>
  Time,

  /// <summary>The universal class tag value for Sequence.</summary>
  Sequence,

  /// <summary>The universal class tag value for Sequence-Of.</summary>
  SequenceOf,

  /// <summary>The universal class tag value for Set.</summary>
  Set,

  /// <summary>The universal class tag value for Set-Of.</summary>
  SetOf,

  /// <summary>The universal class tag value for NumericString.</summary>
  NumericString,

  /// <summary>The universal class tag value for PrintableString.</summary>
  PrintableString,

  /// <summary>The universal class tag value for T61String (TeletexString).</summary>
  T61String,

  /// <summary>The universal class tag value for TeletexString (T61String).</summary>
  TeletexString,

  /// <summary>The universal class tag value for VideotexString.</summary>
  VideotexString,

  /// <summary>The universal class tag value for IA5String.</summary>
  IA5String,

  /// <summary>The universal class tag value for UTCTime.</summary>
  UtcTime,

  /// <summary>The universal class tag value for GeneralizedTime.</summary>
  GeneralizedTime,

  /// <summary>The universal class tag value for GraphicString.</summary>
  GraphicString,

  /// <summary>The universal class tag value for ISO646String (VisibleString).</summary>
  ISO646String,

  /// <summary>The universal class tag value for VisibleString (ISO646String).</summary>
  VisibleString,

  /// <summary>The universal class tag value for GeneralString.</summary>
  GeneralString,

  /// <summary>The universal class tag value for UniversalString.</summary>
  UniversalString,

  /// <summary>The universal class tag value for an unrestricted character string.</summary>
  UnrestrictedCharacterString,

  /// <summary>The universal class tag value for BMPString.</summary>
  BMPString,

  /// <summary>The universal class tag value for Date.</summary>
  Date,

  /// <summary>The universal class tag value for Time-Of-Day.</summary>
  TimeOfDay,

  /// <summary>The universal class tag value for Date-Time.</summary>
  DateTime,

  /// <summary>The universal class tag value for Duration.</summary>
  Duration,

  /// <summary>The universal class tag value for Object Identifier Internationalized Resource Identifier (IRI).</summary>
  ObjectIdentifierIRI,

  /// <summary>The universal class tag value for Relative Object Identifier Internationalized Resource Identifier (IRI).</summary>
  RelativeObjectIdentifierIRI,
}
