/// Fill the first `Count` bytes of `X` with `Value`. Pass the byte length,
/// for example `FillByte(Buffer, SizeOf(Buffer), 0)`. Some targets use SizeUInt.
procedure FillByte(var X; Count: SizeInt; Value: Byte);

/// Count the set bits in one byte. For example, `PopCnt(Byte(5))` returns 2.
/// The result is a Byte on older runtimes and 8-bit targets.
function PopCnt(const AValue: Byte): Word;

/// Count set bits across a 16-bit value. The result ranges from 0 through 16.
function PopCnt(const AValue: Word): Word;

/// Count set bits across a 32-bit value. The compiler selects the appropriate
/// implementation for the target architecture.
function PopCnt(const AValue: DWord): Word;

/// Count set bits across a 64-bit value. The result ranges from 0 through 64.
function PopCnt(const AValue: QWord): Word;

/// Construct a far pointer from a selector and offset on segmented targets.
/// On 16-bit targets both arguments use Word.
function Ptr(Sel, Off: LongInt): FarPointer;

/// Encode the source byte string as UTF-8 using its associated code page.
/// Pass a string whose declared encoding describes the bytes it contains.
function AnsiToUtf8(const S: RawByteString): RawByteString;
