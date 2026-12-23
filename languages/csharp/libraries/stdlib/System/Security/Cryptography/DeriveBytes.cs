using System.Security.Cryptography;

/// <summary>Represents the abstract base class from which all classes that derive byte sequences of a specified length inherit.</summary>
public class DeriveBytes {

  /// <summary>When overridden in a derived class, releases all resources used by the current instance of the `System.Security.Cryptography.DeriveBytes` class.</summary>
  public void Dispose();

  /// <summary>When overridden in a derived class, returns pseudo-random key bytes.</summary>
  /// <param name="cb">The number of pseudo-random key bytes to generate.</param>
  /// <returns>A byte array filled with pseudo-random key bytes.</returns>
  public byte[] GetBytes(int cb);

  /// <summary>When overridden in a derived class, resets the state of the operation.</summary>
  public void Reset();
}
