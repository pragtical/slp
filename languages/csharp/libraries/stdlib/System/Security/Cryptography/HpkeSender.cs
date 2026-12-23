using System.Security.Cryptography;

/// <summary>Use `HpkeSender` from `System.Security.Cryptography.HpkeSender`.</summary>
public class HpkeSender {

  /// <summary>Access the `HpkeSuite` property `HpkeSender.Suite`.</summary>
  public HpkeSuite Suite { get; }

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Export(exporterContext, length)` to obtain a `byte[]` value.</summary>
  public byte[] Export(byte[] exporterContext, int length);

  /// <summary>Call `Export(exporterContext, length)` to obtain a `byte[]` value.</summary>
  public byte[] Export(ReadOnlySpan<byte> exporterContext, int length);

  /// <summary>Call `Export(exporterContext, destination)`.</summary>
  public void Export(ReadOnlySpan<byte> exporterContext, Span<byte> destination);

  /// <summary>Call `Seal(plaintext, associatedData)` to obtain a `byte[]` value.</summary>
  public byte[] Seal(byte[] plaintext, byte[] associatedData = default);

  /// <summary>Call `Seal(plaintext, associatedData)` to obtain a `byte[]` value.</summary>
  public byte[] Seal(ReadOnlySpan<byte> plaintext, ReadOnlySpan<byte> associatedData = default);

  /// <summary>Call `Seal(plaintext, ciphertext, associatedData)`.</summary>
  public void Seal(ReadOnlySpan<byte> plaintext, Span<byte> ciphertext, ReadOnlySpan<byte> associatedData = default);
}
