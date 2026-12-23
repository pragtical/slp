using System.Security.Cryptography;

/// <summary>Provides methods for reading and writing the IETF RFC 7468 subset of PEM (Privacy-Enhanced Mail) textual encodings. This class cannot be inherited.</summary>
public class PemEncoding {

  /// <summary>Finds the first PEM-encoded data.</summary>
  /// <param name="pemData">The text containing the PEM-encoded data.</param>
  /// <exception cref="T:System.ArgumentException">`pemData` does not contain a well-formed PEM-encoded value.</exception>
  /// <returns>A value that specifies the location, label, and data location of the encoded data.</returns>
  public static PemFields Find(ReadOnlySpan<char> pemData);

  /// <summary>Finds the first PEM-encoded data.</summary>
  /// <param name="pemData">The text containing the PEM-encoded data.</param>
  /// <exception cref="T:System.ArgumentException">`pemData` does not contain a well-formed PEM-encoded value.</exception>
  /// <returns>A value that specifies the location, label, and data location of the encoded data.</returns>
  public static PemFields FindUtf8(ReadOnlySpan<byte> pemData);

  /// <summary>Determines the length of a PEM-encoded value, in characters, given the length of a label and binary data.</summary>
  /// <param name="labelLength">The length of the label, in characters.</param>
  /// <param name="dataLength">The length of the data, in bytes.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`labelLength` is a negative value. -or- `dataLength` is a negative value. -or- `labelLength` exceeds the maximum possible label length. -or- `dataLength` exceeds the maximum possible encoded data length.</exception>
  /// <exception cref="T:System.ArgumentException">The length of the PEM-encoded value is larger than `System.Int32.MaxValue`.</exception>
  /// <returns>The number of characters in the encoded PEM.</returns>
  public static int GetEncodedSize(int labelLength, int dataLength);

  /// <summary>Attempts to find the first PEM-encoded data.</summary>
  /// <param name="pemData">The text containing the PEM-encoded data.</param>
  /// <param name="fields">When this method returns, contains a value that specifies the location, label, and data location of the encoded data; or, if no PEM-encoded data is found, a value that specifies those locations as empty. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if PEM-encoded data was found; otherwise `false`.</returns>
  public static bool TryFind(ReadOnlySpan<char> pemData, out PemFields fields);

  /// <summary>Attempts to find the first PEM-encoded data.</summary>
  /// <param name="pemData">The text containing the PEM-encoded data.</param>
  /// <param name="fields">When this method returns, contains a value that specifies the location, label, and data location of the encoded data; or that specifies those locations as empty if no PEM-encoded data is found. This parameter is treated as uninitialized.</param>
  /// <returns>`true` if PEM-encoded data was found; otherwise `false`.</returns>
  public static bool TryFindUtf8(ReadOnlySpan<byte> pemData, out PemFields fields);

  /// <summary>Tries to write the provided data and label as PEM-encoded data into a provided buffer.</summary>
  /// <param name="label">The label to write.</param>
  /// <param name="data">The data to write.</param>
  /// <param name="destination">The buffer to receive the PEM-encoded text.</param>
  /// <param name="charsWritten">When this method returns, this parameter contains the number of characters written to `destination`. This parameter is treated as uninitialized.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`label` exceeds the maximum possible label length. -or- `data` exceeds the maximum possible encoded data length.</exception>
  /// <exception cref="T:System.ArgumentException">The resulting PEM-encoded text is larger than `System.Int32.MaxValue`. -or- `label` contains invalid characters.</exception>
  /// <returns>`true` if `destination` is large enough to contain the PEM-encoded text, otherwise `false`.</returns>
  public static bool TryWrite(ReadOnlySpan<char> label, ReadOnlySpan<byte> data, Span<char> destination, out int charsWritten);

  /// <summary>Tries to write the provided data and label as PEM-encoded data into a provided buffer.</summary>
  /// <param name="utf8Label">The label to write.</param>
  /// <param name="data">The data to write.</param>
  /// <param name="destination">The buffer to receive the PEM-encoded text.</param>
  /// <param name="bytesWritten">When this method returns, this parameter contains the number of UTF-8 encoded bytes written to `destination`.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`utf8Label` exceeds the maximum possible label length. -or- `data` exceeds the maximum possible encoded data length.</exception>
  /// <exception cref="T:System.ArgumentException">The resulting PEM-encoded text is larger than `System.Int32.MaxValue`. - or - `utf8Label` contains invalid characters or is malformed UTF-8.</exception>
  /// <returns>`true` if `destination` is large enough to contain the PEM-encoded text, otherwise `false`.</returns>
  public static bool TryWriteUtf8(ReadOnlySpan<byte> utf8Label, ReadOnlySpan<byte> data, Span<byte> destination, out int bytesWritten);

  /// <summary>Creates an encoded PEM with the given label and data.</summary>
  /// <param name="label">The label to encode.</param>
  /// <param name="data">The data to encode.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`label` exceeds the maximum possible label length. -or- `data` exceeds the maximum possible encoded data length.</exception>
  /// <exception cref="T:System.ArgumentException">The resulting PEM-encoded text is larger than `System.Int32.MaxValue`. -or- `label` contains invalid characters.</exception>
  /// <returns>A character array of the encoded PEM.</returns>
  public static char[] Write(ReadOnlySpan<char> label, ReadOnlySpan<byte> data);

  /// <summary>Creates an encoded PEM with the given label and data.</summary>
  /// <param name="label">The label to encode.</param>
  /// <param name="data">The data to encode.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`label` exceeds the maximum possible label length. -or- `data` exceeds the maximum possible encoded data length.</exception>
  /// <exception cref="T:System.ArgumentException">The resulting PEM-encoded text is larger than `System.Int32.MaxValue`. -or- `label` contains invalid characters.</exception>
  /// <returns>A string of the encoded PEM.</returns>
  public static string WriteString(ReadOnlySpan<char> label, ReadOnlySpan<byte> data);

  /// <summary>Creates an encoded PEM with the given label and data.</summary>
  /// <param name="utf8Label">The label to encode.</param>
  /// <param name="data">The data to encode.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">`utf8Label` exceeds the maximum possible label length. -or- `data` exceeds the maximum possible encoded data length.</exception>
  /// <exception cref="T:System.ArgumentException">The resulting PEM-encoded text is larger than `System.Int32.MaxValue`. -or- `utf8Label` contains invalid characters or is malformed UTF-8.</exception>
  /// <returns>An array containing the bytes representing the UTF-8 encoding of the PEM.</returns>
  public static byte[] WriteUtf8(ReadOnlySpan<byte> utf8Label, ReadOnlySpan<byte> data);
}
