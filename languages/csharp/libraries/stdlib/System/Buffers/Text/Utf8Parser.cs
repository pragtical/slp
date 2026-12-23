using System.Buffers.Text;

/// <summary>Provides static methods to parse Utf8 strings to common data types.</summary>
public class Utf8Parser {

  /// <summary>Parses a `System.Boolean` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string. Supported formats are `'G'`, `'l'`, and `default`.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out bool value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.Byte` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out byte value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.DateTime` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out DateTime value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.DateTimeOffset` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out DateTimeOffset value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.Decimal` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out decimal value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.Double` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out double value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.Guid` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out Guid value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses an `System.Int16` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out short value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses an `System.Int32` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out int value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses an `System.Int64` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out long value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses an `System.SByte` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out sbyte value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.Single` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out float value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.TimeSpan` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out TimeSpan value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.UInt16` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out ushort value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.UInt32` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out uint value, out int bytesConsumed, char standardFormat = '\u0000');

  /// <summary>Parses a `System.UInt64` at the start of a Utf8 string.</summary>
  /// <param name="source">The Utf8 string to parse.</param>
  /// <param name="value">When the method returns, contains the value parsed from `source`, if the parsing operation succeeded.</param>
  /// <param name="bytesConsumed">If the parsing operation was successful, contains the length in bytes of the parsed substring when the method returns. If the method fails, `bytesConsumed` is set to 0.</param>
  /// <param name="standardFormat">The expected format of the Utf8 string.</param>
  /// <returns>`true` for success; `false` if the string was not syntactically valid or an overflow or underflow occurred.</returns>
  public static bool TryParse(ReadOnlySpan<byte> source, out ulong value, out int bytesConsumed, char standardFormat = '\u0000');
}
