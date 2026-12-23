using System.Security.Cryptography;

/// <summary>Use `CompositeMLKemCng` from `System.Security.Cryptography.CompositeMLKemCng`.</summary>
public class CompositeMLKemCng : CompositeMLKem {

  /// <summary>Call `new CompositeMLKemCng(key)`.</summary>
  public CompositeMLKemCng(CngKey key);

  /// <summary>Call `GetKey()` to obtain a `CngKey` value.</summary>
  public CngKey GetKey();
}
