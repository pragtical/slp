uses SysUtils;

/// Convert an integer to decimal text. Add `SysUtils` to the uses clause.
function IntToStr(Value: Integer): string;

/// Parse integer text. Invalid input raises `EConvertError`. Use `TryStrToInt` when invalid input is expected.
function StrToInt(S: string): LongInt;

/// Return a copy with letters converted to uppercase. Check the applicable code page for non-ASCII text.
function UpperCase(S: string): string;

/// Return a lowercase copy of the input. The original string is unchanged.
function LowerCase(S: string): string;

/// Remove leading and trailing whitespace.
function Trim(S: string): string;

/// Test whether the path identifies an existing file. Use `DirectoryExists` when a directory is expected.
function FileExists(FileName: string): Boolean;

/// Return the process working directory. The string type follows the
/// configured RTL string mode. Use `ExpandFileName` to resolve relative names.
function GetCurrentDir(): string;
