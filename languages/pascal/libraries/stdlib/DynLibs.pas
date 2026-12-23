uses DynLibs;

/// Resolve an exported symbol by its exact name in a loaded library.
/// Check the result for `nil` and keep the library loaded while using it.
function GetProcedureAddress(Lib: TLibHandle; const ProcName: AnsiString): Pointer;

/// Look up an export by ordinal on platforms that support numbered exports.
/// Check for a missing entry before using the pointer.
function GetProcedureAddress(Lib: TLibHandle; Ordinal: TOrdinalEntry): Pointer;

/// Short name for `GetProcedureAddress`. Use the calling convention and
/// argument types specified by the library before calling the result.
function GetProcAddress(Lib: TLibHandle; const ProcName: AnsiString): Pointer;
