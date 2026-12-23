using System.Formats.Asn1;

/// <summary>The exception that is thrown when an encoded ASN.1 value cannot be successfully decoded.</summary>
public class AsnContentException : Exception {

  /// <summary>Initializes a new instance of the `System.Formats.Asn1.AsnContentException` class, using the default message.</summary>
  public AsnContentException();

  /// <summary>Initializes a new instance of the `System.Formats.Asn1.AsnContentException` class, using the provided message.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  public AsnContentException(string message);

  /// <summary>Initializes a new instance of the `System.Formats.Asn1.AsnContentException` class, using the provided message and exception that is the cause of this exception.</summary>
  /// <param name="message">The error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception.</param>
  public AsnContentException(string message, Exception inner);
}
