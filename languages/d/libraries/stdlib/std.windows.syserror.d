import std.windows.syserror;
/// Write the operating system’s description of an error code to the output sink.
bool putSysError(Writer)(DWORD code, Writer w, /*WORD*/int langId = 0);
/// Check a Windows API result and raise a Windows exception with system error information when the condition fails.
T wenforce(T, S = string);
/// Check a Windows API result and raise a Windows exception with system error information when the condition fails.
T wenforce(T)(T condition, const(char)[] name, const(wchar)* namez, string file = __FILE__, size_t line = __LINE__);
