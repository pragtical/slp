using System.Runtime.InteropServices;

/// <summary>Specifies that the P/Invoke marked with this attribute should be linked in as a WASM import.</summary>
public class WasmImportLinkageAttribute : Attribute {

  /// <summary>Instance constructor.</summary>
  public WasmImportLinkageAttribute();
}
