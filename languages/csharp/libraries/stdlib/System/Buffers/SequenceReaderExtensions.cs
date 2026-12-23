using System.Buffers;

/// <summary>Provides extended functionality for the `System.Buffers.SequenceReader` class that allows reading of endian specific numeric values from binary data.</summary>
public class SequenceReaderExtensions {

  /// <summary>Call `SequenceReaderExtensions.TryReadBigEndian(reader, value)` to obtain a `bool` value.</summary>
  public static bool TryReadBigEndian(ref SequenceReader<byte> reader, out short value);

  /// <summary>Call `SequenceReaderExtensions.TryReadBigEndian(reader, value)` to obtain a `bool` value.</summary>
  public static bool TryReadBigEndian(ref SequenceReader<byte> reader, out int value);

  /// <summary>Call `SequenceReaderExtensions.TryReadBigEndian(reader, value)` to obtain a `bool` value.</summary>
  public static bool TryReadBigEndian(ref SequenceReader<byte> reader, out long value);

  /// <summary>Call `SequenceReaderExtensions.TryReadLittleEndian(reader, value)` to obtain a `bool` value.</summary>
  public static bool TryReadLittleEndian(ref SequenceReader<byte> reader, out short value);

  /// <summary>Call `SequenceReaderExtensions.TryReadLittleEndian(reader, value)` to obtain a `bool` value.</summary>
  public static bool TryReadLittleEndian(ref SequenceReader<byte> reader, out int value);

  /// <summary>Call `SequenceReaderExtensions.TryReadLittleEndian(reader, value)` to obtain a `bool` value.</summary>
  public static bool TryReadLittleEndian(ref SequenceReader<byte> reader, out long value);
}
