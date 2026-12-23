/// Loads the specified DLL. Returns the DLL handle if the DLL was loaded successfully, zero otherwise. If zero is returned then ErrorCode specifies the error that occurred. Use SysErrorMessage (ErrorCode) to get a description of the error.
function LoadDLL(const DLLName: String; var ErrorCode: Integer): HMODULE;

/// Calls the specified function in a DLL specified using the DLL handle returned by LoadDLL . Returns True if the procedure was called successfully, False otherwise. The function must use the standard calling convention, accept two NativeInt parameters and return a NativeInt result.
function CallDLLProc(const DLLHandle: HMODULE; const ProcName: String; const Param1, Param2: NativeInt; var Result: NativeInt): Boolean;

/// Unloads a DLL specified using the DLL handle returned by LoadDLL .
function FreeDLL(const DLLHandle: HMODULE): Boolean;

/// Casts a string to an integer so that a string can be passed to a DLL using CallDLLProc .
function CastStringToInteger(var S: String): NativeInt;

/// Casts an integer to a string so that a string can be received from a DLL using CallDLLProc .
function CastIntegerToString(const L: NativeInt): String;
