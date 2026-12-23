using System.Runtime.InteropServices;

/// <summary>Indicates that the HRESULT signature transformation that takes place during COM interop calls should be suppressed.</summary>
public class PreserveSigAttribute : Attribute {

  /// <summary>Initializes a new instance of the `System.Runtime.InteropServices.PreserveSigAttribute` class.</summary>
  public PreserveSigAttribute();
}
