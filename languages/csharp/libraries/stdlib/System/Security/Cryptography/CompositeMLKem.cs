using System.Security.Cryptography;

/// <summary>Use `CompositeMLKem` from `System.Security.Cryptography.CompositeMLKem`.</summary>
public class CompositeMLKem {

  /// <summary>Access the `CompositeMLKemAlgorithm` property `CompositeMLKem.Algorithm`.</summary>
  public CompositeMLKemAlgorithm Algorithm { get; }

  /// <summary>Call `Decapsulate(ciphertext)` to obtain a `byte[]` value.</summary>
  public byte[] Decapsulate(byte[] ciphertext);

  /// <summary>Call `Decapsulate(ciphertext, sharedSecret)`.</summary>
  public void Decapsulate(ReadOnlySpan<byte> ciphertext, Span<byte> sharedSecret);

  /// <summary>Call `Dispose()`.</summary>
  public void Dispose();

  /// <summary>Call `Encapsulate(ciphertext, sharedSecret)`.</summary>
  public void Encapsulate(out byte[] ciphertext, out byte[] sharedSecret);

  /// <summary>Call `Encapsulate(ciphertext, sharedSecret)`.</summary>
  public void Encapsulate(Span<byte> ciphertext, Span<byte> sharedSecret);

  /// <summary>Call `ExportDecapsulationKey()` to obtain a `byte[]` value.</summary>
  public byte[] ExportDecapsulationKey();

  /// <summary>Call `ExportDecapsulationKey(destination)` to obtain a `int` value.</summary>
  public int ExportDecapsulationKey(Span<byte> destination);

  /// <summary>Call `ExportEncapsulationKey()` to obtain a `byte[]` value.</summary>
  public byte[] ExportEncapsulationKey();

  /// <summary>Call `ExportEncapsulationKey(destination)` to obtain a `int` value.</summary>
  public int ExportEncapsulationKey(Span<byte> destination);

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

  /// <summary>Call `CompositeMLKem.GenerateKey(algorithm)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem GenerateKey(CompositeMLKemAlgorithm algorithm);

  /// <summary>Call `CompositeMLKem.ImportDecapsulationKey(algorithm, source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportDecapsulationKey(CompositeMLKemAlgorithm algorithm, byte[] source);

  /// <summary>Call `CompositeMLKem.ImportDecapsulationKey(algorithm, source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportDecapsulationKey(CompositeMLKemAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Call `CompositeMLKem.ImportEncapsulationKey(algorithm, source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportEncapsulationKey(CompositeMLKemAlgorithm algorithm, byte[] source);

  /// <summary>Call `CompositeMLKem.ImportEncapsulationKey(algorithm, source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportEncapsulationKey(CompositeMLKemAlgorithm algorithm, ReadOnlySpan<byte> source);

  /// <summary>Call `CompositeMLKem.ImportEncryptedPkcs8PrivateKey(passwordBytes, source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<byte> passwordBytes, ReadOnlySpan<byte> source);

  /// <summary>Call `CompositeMLKem.ImportEncryptedPkcs8PrivateKey(password, source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportEncryptedPkcs8PrivateKey(ReadOnlySpan<char> password, ReadOnlySpan<byte> source);

  /// <summary>Call `CompositeMLKem.ImportEncryptedPkcs8PrivateKey(password, source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportEncryptedPkcs8PrivateKey(string password, byte[] source);

  /// <summary>Call `CompositeMLKem.ImportFromEncryptedPem(source, passwordBytes)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<byte> passwordBytes);

  /// <summary>Call `CompositeMLKem.ImportFromEncryptedPem(source, password)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportFromEncryptedPem(ReadOnlySpan<char> source, ReadOnlySpan<char> password);

  /// <summary>Call `CompositeMLKem.ImportFromEncryptedPem(source, passwordBytes)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportFromEncryptedPem(string source, byte[] passwordBytes);

  /// <summary>Call `CompositeMLKem.ImportFromEncryptedPem(source, password)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportFromEncryptedPem(string source, string password);

  /// <summary>Call `CompositeMLKem.ImportFromPem(source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportFromPem(ReadOnlySpan<char> source);

  /// <summary>Call `CompositeMLKem.ImportFromPem(source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportFromPem(string source);

  /// <summary>Call `CompositeMLKem.ImportPkcs8PrivateKey(source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportPkcs8PrivateKey(byte[] source);

  /// <summary>Call `CompositeMLKem.ImportPkcs8PrivateKey(source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportPkcs8PrivateKey(ReadOnlySpan<byte> source);

  /// <summary>Call `CompositeMLKem.ImportSubjectPublicKeyInfo(source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportSubjectPublicKeyInfo(byte[] source);

  /// <summary>Call `CompositeMLKem.ImportSubjectPublicKeyInfo(source)` to obtain a `CompositeMLKem` value.</summary>
  public static CompositeMLKem ImportSubjectPublicKeyInfo(ReadOnlySpan<byte> source);

  /// <summary>Call `CompositeMLKem.IsAlgorithmSupported(algorithm)` to obtain a `bool` value.</summary>
  public static bool IsAlgorithmSupported(CompositeMLKemAlgorithm algorithm);

  /// <summary>Call `TryExportDecapsulationKey(destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryExportDecapsulationKey(Span<byte> destination, out int bytesWritten);

  /// <summary>Call `TryExportEncapsulationKey(destination, bytesWritten)` to obtain a `bool` value.</summary>
  public bool TryExportEncapsulationKey(Span<byte> destination, out int bytesWritten);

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
