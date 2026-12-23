using System.ComponentModel.Design;

/// <summary>Provides support for design-time license context serialization.</summary>
public class DesigntimeLicenseContextSerializer {

  /// <summary>Serializes the licenses within the specified design-time license context using the specified key and output stream.</summary>
  /// <param name="o">The stream to output to.</param>
  /// <param name="cryptoKey">The key to use for encryption.</param>
  /// <param name="context">A `System.ComponentModel.Design.DesigntimeLicenseContext` indicating the license context.</param>
  public static void Serialize(Stream o, string cryptoKey, DesigntimeLicenseContext context);
}
