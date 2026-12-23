using System.Security.Cryptography;

/// <summary>Represents Abstract Syntax Notation One (ASN.1)-encoded data.</summary>
public class AsnEncodedData {

  /// <summary>Gets or sets the `System.Security.Cryptography.Oid` value for an `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <returns>An `System.Security.Cryptography.Oid` object.</returns>
  public Oid Oid { get; set; }

  /// <summary>Gets or sets the Abstract Syntax Notation One (ASN.1)-encoded data represented in a byte array.</summary>
  /// <exception cref="T:System.ArgumentNullException">The value is `null`.</exception>
  /// <returns>A byte array that represents the Abstract Syntax Notation One (ASN.1)-encoded data.</returns>
  public byte[] RawData { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AsnEncodedData` class using a byte array.</summary>
  /// <param name="rawData">A byte array that contains Abstract Syntax Notation One (ASN.1)-encoded data.</param>
  public AsnEncodedData(byte[] rawData);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AsnEncodedData` class from existing encoded data.</summary>
  /// <param name="rawData">The Abstract Syntax Notation One (ASN.1)-encoded data.</param>
  public AsnEncodedData(ReadOnlySpan<byte> rawData);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AsnEncodedData` class using an instance of the `System.Security.Cryptography.AsnEncodedData` class.</summary>
  /// <param name="asnEncodedData">An instance of the `System.Security.Cryptography.AsnEncodedData` class.</param>
  /// <exception cref="T:System.ArgumentNullException">`asnEncodedData` is `null`.</exception>
  public AsnEncodedData(AsnEncodedData asnEncodedData);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AsnEncodedData` class using an `System.Security.Cryptography.Oid` object and a byte array.</summary>
  /// <param name="oid">An `System.Security.Cryptography.Oid` object.</param>
  /// <param name="rawData">A byte array that contains Abstract Syntax Notation One (ASN.1)-encoded data.</param>
  public AsnEncodedData(Oid oid, byte[] rawData);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AsnEncodedData` class from an object identifier (OID) and existing encoded data.</summary>
  /// <param name="oid">The object identifier for this data.</param>
  /// <param name="rawData">The Abstract Syntax Notation One (ASN.1)-encoded data.</param>
  public AsnEncodedData(Oid oid, ReadOnlySpan<byte> rawData);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AsnEncodedData` class using a byte array.</summary>
  /// <param name="oid">A string that represents `System.Security.Cryptography.Oid` information.</param>
  /// <param name="rawData">A byte array that contains Abstract Syntax Notation One (ASN.1)-encoded data.</param>
  public AsnEncodedData(string oid, byte[] rawData);

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.AsnEncodedData` class from an object identifier (OID) and existing encoded data.</summary>
  /// <param name="oid">The object identifier for this data.</param>
  /// <param name="rawData">The Abstract Syntax Notation One (ASN.1)-encoded data.</param>
  public AsnEncodedData(string oid, ReadOnlySpan<byte> rawData);

  /// <summary>Copies information from an `System.Security.Cryptography.AsnEncodedData` object.</summary>
  /// <param name="asnEncodedData">The `System.Security.Cryptography.AsnEncodedData` object to base the new object on.</param>
  /// <exception cref="T:System.ArgumentNullException">`asnEncodedData` is `null`.</exception>
  public void CopyFrom(AsnEncodedData asnEncodedData);

  /// <summary>Returns a formatted version of the Abstract Syntax Notation One (ASN.1)-encoded data as a string.</summary>
  /// <param name="multiLine">`true` if the return string should contain carriage returns; otherwise, `false`.</param>
  /// <returns>A formatted string that represents the Abstract Syntax Notation One (ASN.1)-encoded data.</returns>
  public string Format(bool multiLine);
}
