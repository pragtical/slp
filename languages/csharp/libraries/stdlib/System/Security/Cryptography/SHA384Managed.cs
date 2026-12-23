using System.Security.Cryptography;

/// <summary>Computes the `System.Security.Cryptography.SHA384` hash for the input data using the managed library.</summary>
public class SHA384Managed : SHA384 {

  /// <summary>Initializes a new instance of the `System.Security.Cryptography.SHA384Managed` class.</summary>
  /// <exception cref="T:System.InvalidOperationException">The Federal Information Processing Standards (FIPS) security setting is enabled. This implementation is not part of the Windows Platform FIPS-validated cryptographic algorithms.</exception>
  public SHA384Managed();

  /// <summary>Initializes an instance of `System.Security.Cryptography.SHA384Managed`.</summary>
  public void Initialize();
}
