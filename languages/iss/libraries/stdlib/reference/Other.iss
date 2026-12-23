/// Suspends the execution of Setup or Uninstall for a specified interval.
procedure Sleep(const Milliseconds: Cardinal);

/// Returns a random number within the range 0 <= X < Range .
function Random(const Range: Integer): Integer;

/// Beeps.
procedure Beep();

/// Returns the absolute value of E .
function Abs(E: Extended): Extended;

/// Returns the value of E rounded to the integer number.
function Round(const E: Extended): Int64;

/// Returns the truncated value of E ; that is, E rounded toward zero, as an integer number.
function Trunc(const E: Extended): Int64;

/// Returns the integer part of E ; that is, E rounded toward zero.
function Int(const E: Extended): Extended;

/// Multiplies two 32-bit values ( Number and Numerator ) and then divides the 64-bit result by a third 32-bit value ( Denominator ). The final result is rounded to the nearest integer.
function MulDiv(const Number, Numerator, Denominator: Integer): Integer;

/// Sets the FPU control word.
procedure Set8087CW(NewCW: Word);

/// Returns the current value of the FPU control word.
function Get8087CW(): Word;

/// Returns the lowest value or lower bound of X . Cannot be used with type parameters.
function Low(var X): Int64;

/// Returns the highest value or upper bound of X . Cannot be used with type parameters.
function High(var X): Int64;

/// Returns the number of bytes occupied by X . Cannot be used with type parameters.
function SizeOf(var X): LongInt;

/// Returns True if X is not nil . For strings and PChar values, returns True if X isn't empty. Returns False otherwise.
function Assigned(var X): Boolean;

/// Increments X by 1.
procedure Inc(var X: Ordinal);

/// Decrements X by 1.
procedure Dec(var X: Ordinal);

/// Returns the successor of X .
function Succ(X: Ordinal): Ordinal;

/// Returns the predecessor of X .
function Pred(X: Ordinal): Ordinal;

/// Adds an element to a set.
procedure Include(var S: Set; I: Ordinal);

/// Removes an element from a set.
procedure Exclude(var S: Set; I: Ordinal);

/// Makes sure that Setup or Uninstall is visible and the foreground window.
procedure BringToFrontAndRestore();
