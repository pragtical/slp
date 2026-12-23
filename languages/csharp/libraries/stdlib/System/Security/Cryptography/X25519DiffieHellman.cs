using System.Security.Cryptography;

/// <summary>Use `X25519DiffieHellman` from `System.Security.Cryptography.X25519DiffieHellman`.</summary>
public class X25519DiffieHellman {

  /// <summary>Read `X25519DiffieHellman.PrivateKeySizeInBytes` as a `int` value.</summary>
  public const int PrivateKeySizeInBytes;

  /// <summary>Read `X25519DiffieHellman.PublicKeySizeInBytes` as a `int` value.</summary>
  public const int PublicKeySizeInBytes;

  /// <summary>Read `X25519DiffieHellman.SecretAgreementSizeInBytes` as a `int` value.</summary>
  public const int SecretAgreementSizeInBytes;

  /// <summary>Access the `bool` property `X25519DiffieHellman.IsSupported`.</summary>
  public static bool IsSupported { get; }

  /// <summary>Call `DeriveRawSecretAgreement(otherParty)` to obtain a `byte[]` value.</summary>
  public byte[] DeriveRawSecretAgreement(X25519DiffieHellman otherParty);

  /// <summary>Call `DeriveRawSecretAgreement(otherPartyPublicKey)` to obtain a `byte[]` value.</summary>
  public byte[] DeriveRawSecretAgreement(byte[] otherPartyPublicKey);

  /// <summary>Call `DeriveRawSecretAgreement(otherParty, destination)`.</summary>
  public void DeriveRawSecretAgreement(X25519DiffieHellman otherParty, Span<byte> destination);

  /// <summary>Call `DeriveRawSecretAgreement(otherPartyPublicKey, destination)`.</summary>
  public void DeriveRawSecretAgreement(ReadOnlySpan<byte> otherPartyPublicKey, Span<byte> destination);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `ExportPrivateKey()` to obtain a `byte[]` value.</summary>
  public byte[] ExportPrivateKey();

  /// <summary>Call `ExportPrivateKey(destination)`.</summary>
  public void ExportPrivateKey(Span<byte> destination);

  /// <summary>Call `ExportPublicKey()` to obtain a `byte[]` value.</summary>
  public byte[] ExportPublicKey();

  /// <summary>Call `ExportPublicKey(destination)`.</summary>
  public void ExportPublicKey(Span<byte> destination);

  /// <summary>Call `ExportEncryptedPkcs8PrivateKey(passwordBytes, pbeParameters)` to obtain a `byte[]` value.</summary>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters);

  /// <summary>Call `ExportEncryptedPkcs8PrivateKey(password, pbeParameters)` to obtain a `byte[]` value.</summary>
  public byte[] ExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters);

  /// <summary>Call `ExportEncryptedPkcs8PrivateKey(password, pbeParameters)` to obtain a `byte[]` value.</summary>
  public byte[] ExportEncryptedPkcs8PrivateKey(string password, PbeParameters pbeParameters);

  /// <summary>Call `ExportEncryptedPkcs8PrivateKeyPem(passwordBytes, pbeParameters)` to obtain a `string` value.</summary>
  public string ExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters);

  /// <summary>Call `ExportEncryptedPkcs8PrivateKeyPem(password, pbeParameters)` to obtain a `string` value.</summary>
  public string ExportEncryptedPkcs8PrivateKeyPem(ReadOnlySpan<char> password, PbeParameters pbeParameters);

  /// <summary>Call `ExportEncryptedPkcs8PrivateKeyPem(password, pbeParameters)` to obtain a `string` value.</summary>
  public string ExportEncryptedPkcs8PrivateKeyPem(string password, PbeParameters pbeParameters);

  /// <summary>Call `ExportPkcs8PrivateKey()` to obtain a `byte[]` value.</summary>
  public byte[] ExportPkcs8PrivateKey();

  /// <summary>Call `ExportPkcs8PrivateKeyPem()` to obtain a `string` value.</summary>
  public string ExportPkcs8PrivateKeyPem();

  /// <summary>Call `ExportSubjectPublicKeyInfo()` to obtain a `byte[]` value.</summary>
  public byte[] ExportSubjectPublicKeyInfo();

  /// <summary>Call `ExportSubjectPublicKeyInfoPem()` to obtain a `string` value.</summary>
  public string ExportSubjectPublicKeyInfoPem();

  /// <summary>Call `X25519DiffieHellman.GenerateKey()` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman GenerateKey();

  /// <summary>Call `X25519DiffieHellman.ImportEncryptedPkcs8PrivateKey(passwordBytes, source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source);

  /// <summary>Call `X25519DiffieHellman.ImportEncryptedPkcs8PrivateKey(password, source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, ReadOnlySpan<byte> source);

  /// <summary>Call `X25519DiffieHellman.ImportEncryptedPkcs8PrivateKey(password, source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportEncryptedPkcs8PrivateKey(string password, byte[] source);

  /// <summary>Call `X25519DiffieHellman.ImportFromEncryptedPem(source, passwordBytes)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<byte> passwordBytes);

  /// <summary>Call `X25519DiffieHellman.ImportFromEncryptedPem(source, password)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<char> password);

  /// <summary>Call `X25519DiffieHellman.ImportFromEncryptedPem(source, passwordBytes)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportFromEncryptedPem(string source, byte[] passwordBytes);

  /// <summary>Call `X25519DiffieHellman.ImportFromEncryptedPem(source, password)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportFromEncryptedPem(string source, string password);

  /// <summary>Call `X25519DiffieHellman.ImportFromPem(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportFromPem(ReadOnlySpan<char> source);

  /// <summary>Call `X25519DiffieHellman.ImportFromPem(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportFromPem(string source);

  /// <summary>Call `X25519DiffieHellman.ImportPkcs8PrivateKey(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportPkcs8PrivateKey(byte[] source);

  /// <summary>Call `X25519DiffieHellman.ImportPkcs8PrivateKey(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportPkcs8PrivateKey(ReadOnlySpan<byte> source);

  /// <summary>Call `X25519DiffieHellman.ImportPrivateKey(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportPrivateKey(byte[] source);

  /// <summary>Call `X25519DiffieHellman.ImportPrivateKey(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportPrivateKey(ReadOnlySpan<byte> source);

  /// <summary>Call `X25519DiffieHellman.ImportPublicKey(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportPublicKey(byte[] source);

  /// <summary>Call `X25519DiffieHellman.ImportPublicKey(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportPublicKey(ReadOnlySpan<byte> source);

  /// <summary>Call `X25519DiffieHellman.ImportSubjectPublicKeyInfo(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportSubjectPublicKeyInfo(byte[] source);

  /// <summary>Call `X25519DiffieHellman.ImportSubjectPublicKeyInfo(source)` to obtain a `X25519DiffieHellman` value.</summary>
  public static X25519DiffieHellman ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source);

  /// <summary>Call `TryExportEncryptedPkcs8PrivateKey(passwordBytes, pbeParameters, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `TryExportEncryptedPkcs8PrivateKey(password, pbeParameters, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryExportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `TryExportEncryptedPkcs8PrivateKey(password, pbeParameters, destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryExportEncryptedPkcs8PrivateKey(string password, PbeParameters pbeParameters, Span<byte> destination, out int bytesWritten);

  /// <summary>Call `TryExportPkcs8PrivateKey(destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryExportPkcs8PrivateKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `TryExportSubjectPublicKeyInfo(destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryExportSubjectPublicKeyInfo(Span<byte> destination, out int bytesWritten);
}
