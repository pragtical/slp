/// Read the length of the sequence.
function Length(S: string): SizeInt;

/// Copy up to the requested number of characters starting at a one-based string index. A start past the end gives an empty string.
function Copy(S: string, Index: Integer, Count: Integer): string;

/// Return the one-based starting position of the first substring match, or zero if absent.
function Pos(Substr: string, Source: string): SizeInt;

/// Write formatted output followed by a line ending. Call without arguments to emit a blank line.
function WriteLn(values...): procedure;

/// Read values from a text stream and advance to the next line. Check `EOF` before reading a file.
function ReadLn(var values...): procedure;

/// Get an ordinal value's numeric position. For a character, the result is its character code.
function Ord(X: ordinal): Int64;

/// Convert a valid character code to a character. Use `Ord` for the inverse conversion.
function Chr(X: Byte): Char;

/// Return the upper bound of an ordinal type or array. Pair it with `Low` to handle nonzero index bases.
function High(X: array): SizeInt;
