using System.Security.Cryptography;

/// <summary>Use `HpkeRecipient` from `System.Security.Cryptography.HpkeRecipient`.</summary>
public class HpkeRecipient {

  /// <summary>Access the `HpkeSuite` property `HpkeRecipient.Suite`.</summary>
  public HpkeSuite Suite { get; }

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Export(exporterContext, length)` to obtain a `byte[]` value.</summary>
  public byte[] Export(byte[] exporterContext, int length);

  /// <summary>Call `Export(exporterContext, length)` to obtain a `byte[]` value.</summary>
  public byte[] Export(ReadOnlySpan<byte> exporterContext, int length);

  /// <summary>Call `Export(exporterContext, destination)`.</summary>
  public void Export(ReadOnlySpan<byte> exporterContext, Span<byte> destination);

  /// <summary>Call `Open(ciphertext, associatedData)` to obtain a `byte[]` value.</summary>
  public byte[] Open(byte[] ciphertext, byte[] associatedData = default);

  /// <summary>Call `Open(ciphertext, associatedData)` to obtain a `byte[]` value.</summary>
  public byte[] Open(ReadOnlySpan<byte> ciphertext, ReadOnlySpan<byte> associatedData = default);

  /// <summary>Call `Open(ciphertext, plaintext, associatedData)`.</summary>
  public void Open(ReadOnlySpan<byte> ciphertext, Span<byte> plaintext, ReadOnlySpan<byte> associatedData = default);
}
