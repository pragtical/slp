using System.Diagnostics.SymbolStore;

/// <summary>Specifies address types for local variables, parameters, and fields in the methods `System.Diagnostics.SymbolStore.ISymbolWriter.DefineLocalVariable(System.String,System.Reflection.FieldAttributes,System.Byte[],System.Diagnostics.SymbolStore.SymAddressKind,System.Int32,System.Int32,System.Int32,System.Int32,System.Int32)`, `System.Diagnostics.SymbolStore.ISymbolWriter.DefineParameter(System.String,System.Reflection.ParameterAttributes,System.Int32,System.Diagnostics.SymbolStore.SymAddressKind,System.Int32,System.Int32,System.Int32)`, and `System.Diagnostics.SymbolStore.ISymbolWriter.DefineField(System.Diagnostics.SymbolStore.SymbolToken,System.String,System.Reflection.FieldAttributes,System.Byte[],System.Diagnostics.SymbolStore.SymAddressKind,System.Int32,System.Int32,System.Int32)` of the `System.Diagnostics.SymbolStore.ISymbolWriter` interface.</summary>
public enum SymAddressKind {

  /// <summary>A Microsoft intermediate language (MSIL) offset. The `addr1` parameter is the MSIL local variable or parameter index.</summary>
  ILOffset,

  /// <summary>A native Relevant Virtual Address (RVA). The `addr1` parameter is the RVA in the module.</summary>
  NativeRVA,

  /// <summary>A native register address. The `addr1` parameter is the register in which the variable is stored.</summary>
  NativeRegister,

  /// <summary>A register-relative address. The `addr1` parameter is the register, and the `addr2` parameter is the offset.</summary>
  NativeRegisterRelative,

  /// <summary>A native offset. The `addr1` parameter is the offset from the start of the parent.</summary>
  NativeOffset,

  /// <summary>A register-relative address. The `addr1` parameter is the low-order register, and the `addr2` parameter is the high-order register.</summary>
  NativeRegisterRegister,

  /// <summary>A register-relative address. The `addr1` parameter is the low-order register, the `addr2` parameter is the stack register, and the `addr3` parameter is the offset from the stack pointer to the high-order part of the value.</summary>
  NativeRegisterStack,

  /// <summary>A register-relative address. The `addr1` parameter is the stack register, the `addr2` parameter is the offset from the stack pointer to the low-order part of the value, and the `addr3` parameter is the high-order register.</summary>
  NativeStackRegister,

  /// <summary>A bit field. The `addr1` parameter is the position where the field starts, and the `addr2` parameter is the field length.</summary>
  BitField,

  /// <summary>A native section offset. The `addr1` parameter is the section, and the `addr2` parameter is the offset.</summary>
  NativeSectionOffset,
}
