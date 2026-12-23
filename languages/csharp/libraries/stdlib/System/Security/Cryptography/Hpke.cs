using System.Security.Cryptography;

/// <summary>Use `Hpke` from `System.Security.Cryptography.Hpke`.</summary>
public class Hpke {

  /// <summary>Access the `HpkeSuite` property `Hpke.Suite`.</summary>
  public HpkeSuite Suite { get; }

  /// <summary>Call `CreatePskRecipient(encapsulatedSecret, psk, pskId, info)` to obtain a `HpkeRecipient` value.</summary>
  public HpkeRecipient CreatePskRecipient(byte[] encapsulatedSecret, byte[] psk, byte[] pskId, byte[] info = default);

  /// <summary>Call `CreatePskRecipient(encapsulatedSecret, psk, pskId, info)` to obtain a `HpkeRecipient` value.</summary>
  public HpkeRecipient CreatePskRecipient(ReadOnlySpan<byte> encapsulatedSecret, ReadOnlySpan<byte> psk, ReadOnlySpan<byte> pskId, ReadOnlySpan<byte> info = default);

  /// <summary>Call `CreatePskSender(psk, pskId, encapsulatedSecret, info)` to obtain a `HpkeSender` value.</summary>
  public HpkeSender CreatePskSender(byte[] psk, byte[] pskId, out byte[] encapsulatedSecret, byte[] info = default);

  /// <summary>Call `CreatePskSender(psk, pskId, encapsulatedSecret, info)` to obtain a `HpkeSender` value.</summary>
  public HpkeSender CreatePskSender(ReadOnlySpan<byte> psk, ReadOnlySpan<byte> pskId, out byte[] encapsulatedSecret, ReadOnlySpan<byte> info = default);

  /// <summary>Call `CreatePskSender(psk, pskId, encapsulatedSecret, info)` to obtain a `HpkeSender` value.</summary>
  public HpkeSender CreatePskSender(ReadOnlySpan<byte> psk, ReadOnlySpan<byte> pskId, Span<byte> encapsulatedSecret, ReadOnlySpan<byte> info = default);

  /// <summary>Call `CreateRecipient(encapsulatedSecret, info)` to obtain a `HpkeRecipient` value.</summary>
  public HpkeRecipient CreateRecipient(byte[] encapsulatedSecret, byte[] info = default);

  /// <summary>Call `CreateRecipient(encapsulatedSecret, info)` to obtain a `HpkeRecipient` value.</summary>
  public HpkeRecipient CreateRecipient(ReadOnlySpan<byte> encapsulatedSecret, ReadOnlySpan<byte> info = default);

  /// <summary>Call `CreateSender(encapsulatedSecret, info)` to obtain a `HpkeSender` value.</summary>
  public HpkeSender CreateSender(out byte[] encapsulatedSecret, ReadOnlySpan<byte> info = default);

  /// <summary>Call `CreateSender(encapsulatedSecret, info)` to obtain a `HpkeSender` value.</summary>
  public HpkeSender CreateSender(Span<byte> encapsulatedSecret, ReadOnlySpan<byte> info = default);

  /// <summary>Call `Hpke.DeriveKey(suite, ikm)` to obtain a `Hpke` value.</summary>
  public static Hpke DeriveKey(HpkeSuite suite, byte[] ikm);

  /// <summary>Call `Hpke.DeriveKey(suite, ikm)` to obtain a `Hpke` value.</summary>
  public static Hpke DeriveKey(HpkeSuite suite, ReadOnlySpan<byte> ikm);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `ExportDecapsulationKey()` to obtain a `byte[]` value.</summary>
  public byte[] ExportDecapsulationKey();

  /// <summary>Call `ExportDecapsulationKey(destination)`.</summary>
  public void ExportDecapsulationKey(Span<byte> destination);

  /// <summary>Call `ExportEncapsulationKey()` to obtain a `byte[]` value.</summary>
  public byte[] ExportEncapsulationKey();

  /// <summary>Call `ExportEncapsulationKey(destination)`.</summary>
  public void ExportEncapsulationKey(Span<byte> destination);

  /// <summary>Call `Hpke.GenerateKey(suite)` to obtain a `Hpke` value.</summary>
  public static Hpke GenerateKey(HpkeSuite suite);

  /// <summary>Call `Hpke.ImportDecapsulationKey(suite, source)` to obtain a `Hpke` value.</summary>
  public static Hpke ImportDecapsulationKey(HpkeSuite suite, byte[] source);

  /// <summary>Call `Hpke.ImportDecapsulationKey(suite, source)` to obtain a `Hpke` value.</summary>
  public static Hpke ImportDecapsulationKey(HpkeSuite suite, ReadOnlySpan<byte> source);

  /// <summary>Call `Hpke.ImportEncapsulationKey(suite, source)` to obtain a `Hpke` value.</summary>
  public static Hpke ImportEncapsulationKey(HpkeSuite suite, byte[] source);

  /// <summary>Call `Hpke.ImportEncapsulationKey(suite, source)` to obtain a `Hpke` value.</summary>
  public static Hpke ImportEncapsulationKey(HpkeSuite suite, ReadOnlySpan<byte> source);

  /// <summary>Call `Hpke.IsSupported(suite)` to obtain a `bool` value.</summary>
  public static bool IsSupported(HpkeSuite suite);

  /// <summary>Call `Open(encapsulatedSecret, ciphertext, associatedData, info)` to obtain a `byte[]` value.</summary>
  public byte[] Open(byte[] encapsulatedSecret, byte[] ciphertext, byte[] associatedData = default, byte[] info = default);

  /// <summary>Call `Open(encapsulatedSecret, ciphertext, associatedData, info)` to obtain a `byte[]` value.</summary>
  public byte[] Open(ReadOnlySpan<byte> encapsulatedSecret, ReadOnlySpan<byte> ciphertext, ReadOnlySpan<byte> associatedData = default, ReadOnlySpan<byte> info = default);

  /// <summary>Call `Open(encapsulatedSecret, ciphertext, plaintext, associatedData, info)`.</summary>
  public void Open(ReadOnlySpan<byte> encapsulatedSecret, ReadOnlySpan<byte> ciphertext, Span<byte> plaintext, ReadOnlySpan<byte> associatedData = default, ReadOnlySpan<byte> info = default);

  /// <summary>Call `Seal(plaintext, encapsulatedSecret, ciphertext, associatedData, info)`.</summary>
  public void Seal(byte[] plaintext, out byte[] encapsulatedSecret, out byte[] ciphertext, byte[] associatedData = default, byte[] info = default);

  /// <summary>Call `Seal(plaintext, encapsulatedSecret, ciphertext, associatedData, info)`.</summary>
  public void Seal(ReadOnlySpan<byte> plaintext, out byte[] encapsulatedSecret, out byte[] ciphertext, ReadOnlySpan<byte> associatedData = default, ReadOnlySpan<byte> info = default);

  /// <summary>Call `Seal(plaintext, encapsulatedSecret, ciphertext, associatedData, info)`.</summary>
  public void Seal(ReadOnlySpan<byte> plaintext, Span<byte> encapsulatedSecret, Span<byte> ciphertext, ReadOnlySpan<byte> associatedData = default, ReadOnlySpan<byte> info = default);
}
