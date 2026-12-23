/// Make sure reference count of string is 1.
procedure UniqueString(var S : RawByteString);

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(Const Substr : ShortString; Const Source : RawByteString; Offset : Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(Const Substr : RawByteString; Const Source : RawByteString; Offset : Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(c : AnsiChar; Const s : RawByteString; Offset : Sizeint = 1): SizeInt;

/// Return a string consisting of 1 character repeated N times. StringOfChar creates a new String of length l and fills it with the character c.
function StringOfChar(c : Ansichar;l : SizeInt): AnsiString;

/// Convert a string to all uppercase. Upcase returns the uppercase version of its argument C. If its argument is a string, then the complete string is converted to uppercase. The type of the returned value is the same as the type of the argument.
function upcase(const s : ansistring): ansistring;

/// Return lowercase version of a string. Lowercase returns the lowercase version of its argument C. If its argument is a string, then the complete string is converted to lowercase. The type of the returned value is the same as the type of the argument.
function lowercase(const s : ansistring): ansistring;

/// Get the code page of a string.
function StringCodePage(const S: RawByteString): TSystemCodePage;

/// Get the character size of a string.
function StringElementSize(const S: RawByteString): Word;

/// Get the reference count of a string.
function StringRefCount(const S: RawByteString): SizeInt;

/// Set the codepage of a string. SetCodePage sets the codepage of a string S to CodePage. If Convert is True then the string will be transcoded to the new codepage. The resulting string will have reference count 1.
procedure SetCodePage(var s : RawByteString; CodePage : TSystemCodePage; Convert : Boolean = True);

/// Set codepage for conversions from multi-byte strings to single-byte strings. SetMultiByteConversionCodePage sets to CodePage. The effect of this change is that the default codepage used to translate multi-byte (UTF-16) strings to single-byte codepage-aware strings changes, and code page conversions will be done to the new codepage.
procedure SetMultiByteConversionCodePage(CodePage: TSystemCodePage);

/// Set codepage used when passing strings to OS single-byte file system APIs.
procedure SetMultiByteFileSystemCodePage(CodePage: TSystemCodePage);

/// Set codepage used when interpreting strings from OS single-byte file system APIs. SetMultiByteRTLFileSystemCodePage sets the codepage used to interpreted strings returned by single-byte OS file system APIs to CodePage.
procedure SetMultiByteRTLFileSystemCodePage(CodePage: TSystemCodePage);

/// Move data from one location in memory to another.
procedure Move(const source;var dest;count:sizeint);

/// Fill memory region with certain character.
procedure FillChar(var x;count: sizeint;value:byte);

/// Search for a byte in a memory range.
function IndexByte(Const buf;len:sizeint;b:byte): sizeint;

/// Compare 2 memory buffers byte per byte. CompareByte compares two memory regions buf1,buf2 on a byte-per-byte basis for a total of len bytes.
function CompareByte(Const buf1,buf2;len:sizeint): sizeint;

/// Compare two buffers character by character till a null-character is reached. CompareChar0 compares 2 buffers buf1 and buf2 for a maximum length of len or till a null character is reached in either buffer. The result depends on the contents of the buffers:
function CompareChar0(Const buf1,buf2;len:sizeint): sizeint;

/// Truncate a floating point value.
function trunc(c : currency): int64;

/// Round floating point value to nearest integer number. Round rounds X to the closest integer, which may be bigger or smaller than X.
function round(c : currency): int64;

/// Truncate a floating point value.
function trunc(c : comp): int64;

/// Round floating point value to nearest integer number. Round rounds X to the closest integer, which may be bigger or smaller than X.
function round(c : comp): int64;

/// Set the length of a dynamic array. DynArraySetLength sets the length of the dynamic array a to the first dimCnt lengths specified in the array lengthVec. The dynamic array type is described in typeInfo which points to a record of type
procedure DynArraySetLength(var a: Pointer; typeInfo: Pointer; dimCnt: SizeInt; lengthVec: PSizeInt);

/// Return length of dynamic array.
function DynArraySize(a : pointer): tdynarrayindex;

/// Clears a dynamic array.
procedure DynArrayClear(var a: Pointer; typeInfo: Pointer);

/// Return the number of dimensions in a dynamic array.
function DynArrayDim(typeInfo: Pointer): Integer;

/// Return the bounds of the dynamic array. DynArrayBounds returns the bounds of all the dimensions of the dynamic array a with type information typeInfo.
function DynArrayBounds(a: Pointer; typeInfo: Pointer): TBoundArray;

/// Check whether all dimensions have the same size.
function IsDynArrayRectangular(a: Pointer; typeInfo: Pointer): Boolean;

/// Return pointer to indicated element.
function DynArrayIndex(a: Pointer; const indices: array of SizeInt; typeInfo: Pointer): Pointer;

/// Load a dynamic library and return a handle to it. LoadLibrary loads a dynamic library in file Name and returns a handle to it. If the library cannot be loaded, is returned.
function LoadLibrary(const Name : RawByteString): TLibHandle;

/// Load a dynamic library and return a handle to it. LoadLibrary loads a dynamic library in file Name and returns a handle to it. If the library cannot be loaded, is returned.
function LoadLibrary(const Name: UnicodeString): TLibHandle;

/// Load a library safely.
function SafeLoadLibrary(const Name: RawByteString): TLibHandle;

/// Load a library safely.
function SafeLoadLibrary(const Name: UnicodeString): TLibHandle;

/// Unload a previously loaded library.
function UnloadLibrary(Lib : TLibHandle): Boolean;

/// Return an error describing the last library loading error.
function GetLoadErrorStr(): AnsiString;

/// For compatibility with Delphi/Windows: Unload a library.
function FreeLibrary(Lib : TLibHandle): Boolean;

/// Return currently active dynamic library support handler.
procedure GetDynLibsManager(Out Manager : TDynLibsManager);

/// Set a new handler for dynamic library support. SetDynLibsManager sets the handler for dynamic library support to New. Optionally, it returns the currently active handler in Old.
procedure SetDynLibsManager(Const New : TDynLibsManager);

/// Set a new handler for dynamic library support. SetDynLibsManager sets the handler for dynamic library support to New. Optionally, it returns the currently active handler in Old.
procedure SetDynLibsManager(Const New : TDynLibsManager; Out Old: TDynLibsManager);

/// Load a library safely.
function SafeLoadLibrary(const Name : RawByteString): TLibHandle;

/// Load a library safely.
function SafeLoadLibrary(const Name : UnicodeString): TLibHandle;

/// Load a dynamic library and return a handle to it. LoadLibrary loads a dynamic library in file Name and returns a handle to it. If the library cannot be loaded, is returned.
function LoadLibrary(const Name : UnicodeString): TLibHandle;

/// List of currently raised exceptions.
function RaiseList(): PExceptObject;

/// Obtain a reference to the current exception object. AcquireExceptionObject returns the current exception object. It raises the reference count of the exception object, so it will not be freed. Calling this method is only valid within an except block.
function AcquireExceptionObject(): Pointer;

/// Decrease the reference count of the current exception object. ReleaseExceptionObject decreases the reference count of the current exception object. This should be called whenever a reference to the exception object was obtained via the call.
procedure ReleaseExceptionObject();

/// Initialize exceptions.
procedure SysInitExceptions();

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:File;const Name: UnicodeString);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:File;const Name: RawByteString);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:File;const Name: ShortString);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:File;const p: PAnsiChar);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:File;const c: AnsiChar);

/// Open file for writing.
procedure Rewrite(var f:File;l:Longint);

/// Open file for reading. Reset opens a file F for reading. F can be any file type. If F is a text file, or refers to standard I/O (e.g : '') then it is opened read-only, otherwise it is opened using the mode specified in .
procedure Reset(var f:File;l:Longint);

/// Open file for writing.
procedure Rewrite(Var f:File);

/// Open file for reading. Reset opens a file F for reading. F can be any file type. If F is a text file, or refers to standard I/O (e.g : '') then it is opened read-only, otherwise it is opened using the mode specified in .
procedure Reset(Var f:File);

/// Write data from memory to an untyped file.
procedure BlockWrite(Var f:File;Const Buf;Count:Int64;var Result:Int64);

/// Write data from memory to an untyped file.
procedure BlockWrite(Var f:File;Const Buf;Count:Longint;var Result:Longint);

/// Write data from memory to an untyped file.
procedure BlockWrite(Var f:File;Const Buf;Count:Word;var Result:Word);

/// Write data from memory to an untyped file.
procedure BlockWrite(Var f:File;Const Buf;Count:Cardinal;var Result:Cardinal);

/// Write data from memory to an untyped file.
procedure BlockWrite(Var f:File;Const Buf;Count:Word;var Result:Integer);

/// Write data from memory to an untyped file.
procedure BlockWrite(Var f:File;Const Buf;Count:Longint);

/// Read data from an untyped file into memory.
procedure BlockRead(var f:File;var Buf;Count:Int64;var Result:Int64);

/// Read data from an untyped file into memory.
procedure BlockRead(var f:File;var Buf;Count:Longint;var Result:Longint);

/// Read data from an untyped file into memory.
procedure BlockRead(var f:File;var Buf;count:Word;var Result:Word);

/// Read data from an untyped file into memory.
procedure BlockRead(var f:File;var Buf;count:Cardinal;var Result:Cardinal);

/// Read data from an untyped file into memory.
procedure BlockRead(var f:File;var Buf;count:Word;var Result:Integer);

/// Read data from an untyped file into memory.
procedure BlockRead(Var f:File;Var Buf;Count:Int64);

/// Get position in file.
function FilePos(var f:File): Int64;

/// Size of file.
function FileSize(var f:File): Int64;

/// Check for end of file. Eof returns True if the file-pointer has reached the end of the file, or if the file is empty. In all other cases Eof returns False. If no file F is specified, standard input is assumed.
function Eof(var f:File): Boolean;

/// Set file position.
procedure Seek(var f:File;Pos:Int64);

/// Truncate the file at position.
procedure Truncate(Var f:File);

/// Close a file.
procedure Close(var f:File);

/// Delete a file from disk.
procedure Erase(var f : File);

/// Rename file on disk.
procedure Rename(var f : File; const S : UnicodeString);

/// Rename file on disk.
procedure Rename(var f : File;const s : RawByteString);

/// Rename file on disk.
procedure Rename(var f : File;const s : ShortString);

/// Rename file on disk.
procedure Rename(var f:File;const p : PAnsiChar);

/// Rename file on disk.
procedure Rename(var f:File;const c : AnsiChar);

/// Return aligned version of an address.
function align(addr : PtrUInt;alignment : PtrUInt): PtrUInt;

/// Return aligned version of an address.
function align(addr : Pointer;alignment : PtrUInt): Pointer;

/// Fill memory region with certain character.
procedure FillChar(var x;count:SizeInt;value:byte);

/// Fill memory region with 16-bit pattern.
procedure fillword(var x;count : SizeInt;value : word);

/// Fill memory region with 32-bit pattern.
procedure filldword(var x;count : SizeInt;value : dword);

/// Search for a WORD value in a memory range.
function Indexword(Const buf;len:SizeInt;b:word): SizeInt;

/// Search for a DWord value in a memory range.
function IndexDWord(Const buf;len:SizeInt;b:DWord): SizeInt;

/// Return the position of a QWord in a memory range. IndexQWord checks the first len qwords starting at Buf, and returns the position (zero-based) of b. If b does not appear in the first len qwords, then -1 is returned.
function IndexQWord(Const buf;len:SizeInt;b:QWord): SizeInt;

/// Compare 2 memory buffers word per word. CompareWord compares two memory regions buf1,buf2 on a Word-per-Word basis for a total of len Words. (A Word is 2 bytes).
function CompareWord(Const buf1,buf2;len:SizeInt): SizeInt;

/// Compare 2 memory buffers DWord per DWord. CompareDWord compares two memory regions buf1,buf2 on a DWord-per-DWord basis for a total of len DWords. (A DWord is 4 bytes).
function CompareDWord(Const buf1,buf2;len:SizeInt): SizeInt;

/// Move data till first zero character.
procedure MoveChar0(Const buf1;var buf2;len:SizeInt);

/// Return index of a character in null-terminated array of char.
function IndexChar0(Const buf;len:SizeInt;b:AnsiChar): SizeInt;

/// Convert a null-terminated string to a shortstring.
function strpas(p:PAnsiChar): shortstring;

/// Length of an UTF-8 codepoint.
function Utf8CodePointLen(P: PAnsiChar; MaxLookAhead: SizeInt; IncludeCombiningDiacriticalMarks: Boolean): SizeInt;

/// Calculate absolute value.
function abs(l:shortint): shortint;

/// Calculate absolute value.
function abs(l:smallint): smallint;

/// Calculate absolute value.
function abs(l:longint): longint;

/// Is a value odd or even ?
function odd(l:shortint): Boolean;

/// Is a value odd or even ?
function odd(l:byte): Boolean;

/// Is a value odd or even ?
function odd(l:smallint): Boolean;

/// Is a value odd or even ?
function odd(l:word): Boolean;

/// Is a value odd or even ?
function odd(l:longint): boolean;

/// Is a value odd or even ?
function odd(l:longword): boolean;

/// Is a value odd or even ?
function odd(l:int64): boolean;

/// Is a value odd or even ?
function odd(l:qword): boolean;

/// Calculate the square of a value.
function sqr(l:shortint): shortint;

/// Calculate the square of a value.
function sqr(l:smallint): smallint;

/// Calculate the square of a value.
function sqr(l:longint): longint;

/// Calculate absolute value.
function abs(l: Int64): Int64;

/// Calculate the square of a value.
function sqr(l: Int64): Int64;

/// Calculate the square of a value.
function sqr(l: QWord): QWord;

/// Reset the floating point unit.
procedure SysResetFpu();

/// Initialize the FPU.
procedure SysInitFpu();

/// Swap endianness of the argument.
function SwapEndian(const AValue: SmallInt): SmallInt;

/// Swap endianness of the argument.
function SwapEndian(const AValue: Word): Word;

/// Swap endianness of the argument.
function SwapEndian(const AValue: LongInt): LongInt;

/// Swap endianness of the argument.
function SwapEndian(const AValue: DWord): DWord;

/// Swap endianness of the argument.
function SwapEndian(const AValue: Int64): Int64;

/// Swap endianness of the argument.
function SwapEndian(const AValue: QWord): QWord;

/// Convert Big Endian-ordered integer to Native-ordered integer.
function BEtoN(const AValue: SmallInt): SmallInt;

/// Convert Big Endian-ordered integer to Native-ordered integer.
function BEtoN(const AValue: Word): Word;

/// Convert Big Endian-ordered integer to Native-ordered integer.
function BEtoN(const AValue: LongInt): LongInt;

/// Convert Big Endian-ordered integer to Native-ordered integer.
function BEtoN(const AValue: DWord): DWord;

/// Convert Big Endian-ordered integer to Native-ordered integer.
function BEtoN(const AValue: Int64): Int64;

/// Convert Big Endian-ordered integer to Native-ordered integer.
function BEtoN(const AValue: QWord): QWord;

/// Convert Little Endian-ordered integer to Native-ordered integer.
function LEtoN(const AValue: SmallInt): SmallInt;

/// Convert Little Endian-ordered integer to Native-ordered integer.
function LEtoN(const AValue: Word): Word;

/// Convert Little Endian-ordered integer to Native-ordered integer.
function LEtoN(const AValue: LongInt): LongInt;

/// Convert Little Endian-ordered integer to Native-ordered integer.
function LEtoN(const AValue: DWord): DWord;

/// Convert Little Endian-ordered integer to Native-ordered integer.
function LEtoN(const AValue: Int64): Int64;

/// Convert Little Endian-ordered integer to Native-ordered integer.
function LEtoN(const AValue: QWord): QWord;

/// Convert Native-ordered integer to a Big Endian-ordered integer.
function NtoBE(const AValue: SmallInt): SmallInt;

/// Convert Native-ordered integer to a Big Endian-ordered integer.
function NtoBE(const AValue: Word): Word;

/// Convert Native-ordered integer to a Big Endian-ordered integer.
function NtoBE(const AValue: LongInt): LongInt;

/// Convert Native-ordered integer to a Big Endian-ordered integer.
function NtoBE(const AValue: DWord): DWord;

/// Convert Native-ordered integer to a Big Endian-ordered integer.
function NtoBE(const AValue: Int64): Int64;

/// Convert Native-ordered integer to a Big Endian-ordered integer.
function NtoBE(const AValue: QWord): QWord;

/// Convert Native-ordered integer to a Little Endian-ordered integer.
function NtoLE(const AValue: SmallInt): SmallInt;

/// Convert Native-ordered integer to a Little Endian-ordered integer.
function NtoLE(const AValue: Word): Word;

/// Convert Native-ordered integer to a Little Endian-ordered integer.
function NtoLE(const AValue: LongInt): LongInt;

/// Convert Native-ordered integer to a Little Endian-ordered integer.
function NtoLE(const AValue: DWord): DWord;

/// Convert Native-ordered integer to a Little Endian-ordered integer.
function NtoLE(const AValue: Int64): Int64;

/// Convert Native-ordered integer to a Little Endian-ordered integer.
function NtoLE(const AValue: QWord): QWord;

/// Memory Read Barrier.
procedure ReadBarrier();

/// Memory Read Dependency Barrier.
procedure ReadDependencyBarrier();

/// Memory read/write barrier.
procedure ReadWriteBarrier();

/// Memory write barrier.
procedure WriteBarrier();

/// Rotate bits of a byte value to the right.
function RorByte(Const AValue : Byte): Byte;

/// Rotate bits of a byte value to the right.
function RorByte(Const AValue : Byte;const Dist : Byte): Byte;

/// Rotate bits of a byte value to the left.
function RolByte(Const AValue : Byte): Byte;

/// Rotate bits of a byte value to the left.
function RolByte(Const AValue : Byte;const Dist : Byte): Byte;

/// Rotate bits of a word value to the right.
function RorWord(Const AValue : Word): Word;

/// Rotate bits of a word value to the right.
function RorWord(Const AValue : Word;const Dist : Byte): Word;

/// Rotate bits of a word value to the left.
function RolWord(Const AValue : Word): Word;

/// Rotate bits of a word value to the left.
function RolWord(Const AValue : Word;const Dist : Byte): Word;

/// Rotate bits of a DWord (cardinal) value to the right.
function RorDWord(Const AValue : DWord): DWord;

/// Rotate bits of a DWord (cardinal) value to the right.
function RorDWord(Const AValue : DWord;const Dist : Byte): DWord;

/// Rotate bits of a DWord (cardinal) value to the left.
function RolDWord(Const AValue : DWord): DWord;

/// Rotate bits of a DWord (cardinal) value to the left.
function RolDWord(Const AValue : DWord;const Dist : Byte): DWord;

/// Rotate bits of a QWord (64-bit) value to the right.
function RorQWord(Const AValue : QWord): QWord;

/// Rotate bits of a QWord (64-bit) value to the right.
function RorQWord(Const AValue : QWord;const Dist : Byte): QWord;

/// Rotate bits of a QWord (64-bit) value to the left.
function RolQWord(Const AValue : QWord): QWord;

/// Rotate bits of a QWord (64-bit) value to the left.
function RolQWord(Const AValue : QWord;const Dist : Byte): QWord;

/// 8-bit Shift Arithmetic Right.
function SarShortint(Const AValue : Shortint;const Shift : Byte): Shortint;

/// 16-bit Shift Arithmetic Right.
function SarSmallint(Const AValue : Smallint;const Shift : Byte): Smallint;

/// 32-bit Shift Arithmetic Right.
function SarLongint(Const AValue : Longint;const Shift : Byte): Longint;

/// Return the position of the rightmost set bit in an 8-bit value. BsfByte scans the byte AValue, starting at position 0 (rightmost position) and returns the index of the first set bit. The position is measured from the 0-th, rightmost bit.
function BsfByte(Const AValue: Byte): Byte;

/// Return the position of the leftmost set bit in an 8-bit value. BsfByte scans the byte AValue, starting at the leftmost position and working towards position 0, and returns the index of the first set bit. The position is measured from the 0-th, rightmost bit.
function BsrByte(Const AValue: Byte): Byte;

/// Thread-safe increment.
function InterlockedIncrement(var Target: smallint): smallint;

/// Thread-safe decrement.
function InterlockedDecrement(var Target: smallint): smallint;

/// Exchange 2 integers in a thread-safe way.
function InterlockedExchange(var Target: smallint;Source : smallint): smallint;

/// Thread-safe add and exchange of 2 values.
function InterlockedExchangeAdd(var Target: smallint;Source : smallint): smallint;

/// Conditional exchange.
function InterlockedCompareExchange(var Target: smallint; NewValue: smallint; Comperand: smallint): smallint;

/// Thread-safe increment.
function InterlockedIncrement(var Target: longint): longint;

/// Thread-safe decrement.
function InterlockedDecrement(var Target: longint): longint;

/// Exchange 2 integers in a thread-safe way.
function InterlockedExchange(var Target: longint;Source : longint): longint;

/// Thread-safe add and exchange of 2 values.
function InterlockedExchangeAdd(var Target: longint;Source : longint): longint;

/// Conditional exchange.
function InterlockedCompareExchange(var Target: longint; NewValue: longint; Comperand: longint): longint;

/// Raise floating point exception.
procedure float_raise(i: TFPUException);

/// Raise floating point exception.
procedure float_raise(i: TFPUExceptionMask);

/// Convert Turbo Pascal style real to double. The Real2Double function converts a Turbo Pascal style real (6 bytes long) to a native Free Pascal double type. It can be used e.g. to read old binary TP files with FPC and convert them to Free Pascal binary files.
function real2double(r : real48): double;

/// Fast multiply with a power of 10.
function FPower10(val: Extended; Power: Longint): Extended;

/// Extended value record.
procedure TExtended80Rec();

/// Extended value record.
procedure TDoubleRec();

/// Extended value record.
procedure TSingleRec();

/// Return current memory manager. GetMemoryManager stores the current Memory Manager record in MemMgr.
procedure GetMemoryManager(var MemMgr:TMemoryManager);

/// Set a memory manager. SetMemoryManager sets the current memory manager record to MemMgr.
procedure SetMemoryManager(const MemMgr:TMemoryManager);

/// Is the memory manager set.
function IsMemoryManagerSet(): Boolean;

/// Allocate new memory on the heap.
procedure GetMem(Out p:pointer;Size:ptruint);

/// Alias for .
procedure GetMemory(Out p:pointer;Size:ptruint);

/// Release allocated memory.
procedure FreeMem(p:pointer;Size:ptruint);

/// Alias for .
procedure FreeMemory(p:pointer;Size:ptruint);

/// Return the memory manager heap status.
function GetHeapStatus(): THeapStatus;

/// Return FPC heap manager status information.
function GetFPCHeapStatus(): TFPCHeapStatus;

/// Return the size of a memory block.
function MemSize(p:pointer): ptruint;

/// Release allocated memory.
function FreeMem(p:pointer): ptruint;

/// Alias for .
function FreeMemory(p:pointer): ptruint;

/// Allocate new memory on the heap.
function GetMem(size:ptruint): pointer;

/// Alias for .
function GetMemory(size:ptruint): pointer;

/// Allocate and clear memory.
function AllocMem(Size:ptruint): pointer;

/// Re-allocate memory on the heap.
function ReAllocMem(var p:pointer;Size:ptruint): pointer;

/// Alias for .
function ReAllocMemory(p:pointer;Size:ptruint): pointer;

/// Return the status of the FPC heapmanager.
function SysGetFPCHeapStatus(): TFPCHeapStatus;

/// System implementation of .
function SysGetHeapStatus(): THeapStatus;

/// System memory manager memory allocator.
function SysGetMem(size : ptruint): pointer;

/// System memory manager free routine.
function SysFreeMem(p: pointer): ptruint;

/// System memory manager: free size.
function SysMemSize(p: pointer): ptruint;

/// System memory manager: Reallocate memory.
function SysReAllocMem(var p: pointer; size: ptruint): pointer;

/// System memory manager free routine.
function SysFreeMemSize(p: pointer; size: ptruint): ptruint;

/// System memory manager: Allocate memory.
function SysAllocMem(size: ptruint): pointer;

/// Return current memory manager. GetMemoryManager stores the current Memory Manager record in MemMgr.
procedure GetMemoryManager(var MemMgr: TMemoryManager);

/// Set a memory manager. SetMemoryManager sets the current memory manager record to MemMgr.
procedure SetMemoryManager(const MemMgr: TMemoryManager);

/// System memory manager memory allocator.
function SysGetmem(Size:ptruint): Pointer;

/// System memory manager free routine.
function SysFreemem(p:pointer): ptruint;

/// System memory manager free routine.
function SysFreememSize(p:pointer;Size:ptruint): ptruint;

/// System memory manager: free size.
function SysMemSize(p:pointer): ptruint;

/// System memory manager: Allocate memory.
function SysAllocMem(size:ptruint): Pointer;

/// System memory manager: Reallocate memory.
function SysReAllocMem(var p:pointer;size:ptruint): Pointer;

/// Length of a null-terminated string.
function StrLen(p : PWideChar): sizeint;

/// Return the value of PI.
function Pi(): ValReal;

/// Calculate absolute value.
function Abs(d : ValReal): ValReal;

/// Calculate the square of a value.
function Sqr(d : ValReal): ValReal;

/// Calculate the square root of a value.
function Sqrt(d : ValReal): ValReal;

/// Calculate inverse tangent.
function ArcTan(d : ValReal): ValReal;

/// Calculate logarithm.
function Ln(d : ValReal): ValReal;

/// Calculate sine of angle.
function Sin(d : ValReal): ValReal;

/// Calculate cosine of angle.
function Cos(d : ValReal): ValReal;

/// Exponentiate.
function Exp(d : ValReal): ValReal;

/// Round floating point value to nearest integer number. Round rounds X to the closest integer, which may be bigger or smaller than X.
function Round(d : ValReal): int64;

/// Return fractional part of floating point value.
function Frac(d : ValReal): ValReal;

/// Calculate integer part of floating point value.
function Int(d : ValReal): ValReal;

/// Truncate a floating point value.
function Trunc(d : ValReal): int64;

/// Internal function, do not use.
function FMASingle(s1,s2,s3 : single): single;

/// Internal function, do not use.
function FMADouble(d1,d2,d3 : double): double;

/// Internal function, do not use.
function FMAExtended(e1,e2,e3 : extended): extended;

/// Base class of all classes.
procedure TObject();

/// TObject descendent implementing the IUnknown interface.
procedure TInterfacedObject();

/// Open file for reading. Reset opens a file F for reading. F can be any file type. If F is a text file, or refers to standard I/O (e.g : '') then it is opened read-only, otherwise it is opened using the mode specified in .
procedure Reset();

/// System memory manager: attempt to resize memory.
function SysTryResizeMem(var p: pointer; size: ptruint): boolean;

/// System memory manager memory allocator.
function SysGetMem(Size: ptruint): pointer;

/// Check whether a resource is an internal resource.
function Is_IntResource(aStr : PAnsiChar): boolean;

/// Create a language ID.
function MakeLangID(primary,sub : word): word;

/// Windows compatibility type for use in resources.
function HINSTANCE(): TFPResourceHMODULE;

/// Enumerate available resource types.
function EnumResourceTypes(ModuleHandle : TFPResourceHMODULE; EnumFunc : EnumResTypeProc; lParam : PtrInt): LongBool;

/// Enumerate available resource names for a specified resource type.
function EnumResourceNames(ModuleHandle : TFPResourceHMODULE; ResourceType : PAnsiChar; EnumFunc : EnumResNameProc; lParam : PtrInt): LongBool;

/// Enumerate available languages for a resource of given type and name.
function EnumResourceLanguages(ModuleHandle : TFPResourceHMODULE; ResourceType, ResourceName : PAnsiChar; EnumFunc : EnumResLangProc; lParam : PtrInt): LongBool;

/// Locate a resource and return a handle to it.
function FindResource(ModuleHandle: TFPResourceHMODULE; ResourceName, ResourceType: PAnsiChar): TFPResourceHandle;

/// Find a resource based on type, name, language. FindResourceEx looks in module ModuleHandle for a resource of type ResourceType and name ResourceName with language ID Language. Both Resourcename and ResourceName can be specified as a null-terminated array of characters, or as an AnsiString.
function FindResourceEx(ModuleHandle: TFPResourceHMODULE; ResourceType, ResourceName: PAnsiChar; Language : word): TFPResourceHandle;

/// Load a resource for use. LoadResource loads a resource identified by ResHandle from a module identified by ModuleHandleinto memory. It returns a handle to the resource.
function LoadResource(ModuleHandle: TFPResourceHMODULE; ResHandle: TFPResourceHandle): TFPResourceHGLOBAL;

/// Return the size of a particular resource.
function SizeofResource(ModuleHandle: TFPResourceHMODULE; ResHandle: TFPResourceHandle): LongWord;

/// Lock a resource. LockResource locks a resource previously loaded by LoadResource into memory. This means that any attempt to modify the resource will fail while it is locked. The function returns a pointer to the resource location in memory.
function LockResource(ResData: TFPResourceHGLOBAL): Pointer;

/// Unlock a previously locked resource.
function UnlockResource(ResData: TFPResourceHGLOBAL): LongBool;

/// Free a loaded resource.
function FreeResource(ResData: TFPResourceHGLOBAL): LongBool;

/// Locate a resource and return a handle to it.
function FindResource(ModuleHandle: TFPResourceHMODULE; const ResourceName, ResourceType: AnsiString): TFPResourceHandle;

/// Find a resource based on type, name, language. FindResourceEx looks in module ModuleHandle for a resource of type ResourceType and name ResourceName with language ID Language. Both Resourcename and ResourceName can be specified as a null-terminated array of characters, or as an AnsiString.
function FindResourceEx(ModuleHandle: TFPResourceHMODULE; const ResourceType, ResourceName: AnsiString; Language : word): TFPResourceHandle;

/// Locate a resource and return a handle to it.
function FindResource(ModuleHandle: TFPResourceHMODULE; const ResourceName: AnsiString; ResourceType: PAnsiChar): TFPResourceHandle;

/// Find a resource based on type, name, language. FindResourceEx looks in module ModuleHandle for a resource of type ResourceType and name ResourceName with language ID Language. Both Resourcename and ResourceName can be specified as a null-terminated array of characters, or as an AnsiString.
function FindResourceEx(ModuleHandle: TFPResourceHMODULE; ResourceType: PAnsiChar; const ResourceName: AnsiString; Language : word): TFPResourceHandle;

/// Locate a resource and return a handle to it.
function FindResource(ModuleHandle: TFPResourceHMODULE; ResourceName: PAnsiChar; const ResourceType: AnsiString): TFPResourceHandle;

/// Find a resource based on type, name, language. FindResourceEx looks in module ModuleHandle for a resource of type ResourceType and name ResourceName with language ID Language. Both Resourcename and ResourceName can be specified as a null-terminated array of characters, or as an AnsiString.
function FindResourceEx(ModuleHandle: TFPResourceHMODULE; const ResourceType: AnsiString; ResourceName: PAnsiChar; Language : word): TFPResourceHandle;

/// Return the currently active resource manager.
procedure GetResourceManager(var Manager : TResourceManager);

/// Set the resource manager. SetResourceManager sets the active resource manager to Manager. After a call to SetResourceManager, the functions in the Manager record will be used to handle resources.
procedure SetResourceManager(const New : TResourceManager);

/// Initialize managed-type elements in array. InitializeArray initializes managed types in the array pointed to by p. For this, it uses the type information of the elements as specified in typeinfo.
procedure InitializeArray(p, typeInfo: Pointer; count: SizeInt);

/// Finalize managed-type elements in array. FinalizeArray dereferences and clears managed types in the array pointed to by p. For this, it uses the type information of the elements as specified in typeinfo.
procedure FinalizeArray(p, typeInfo: Pointer; count: SizeInt);

/// Copy managed-type elements in array. CopyArray copies count elements containing managed types from the array pointed to by source to the array pointed to by dest. For this, it uses the type information of the elements as specified in typeinfo.
procedure CopyArray(dest, source, typeInfo: Pointer; count: SizeInt);

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function pos(const substr : shortstring;const s : shortstring; Offset : Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function pos(c:ansichar;const s:shortstring; Offset : Sizeint = 1 ): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function pos(const substr : shortstring;c:Ansichar; Offset : Sizeint = 1): SizeInt;

/// Convert a string to all uppercase. Upcase returns the uppercase version of its argument C. If its argument is a string, then the complete string is converted to uppercase. The type of the returned value is the same as the type of the argument.
function upcase(c : Ansichar): Ansichar;

/// Convert a string to all uppercase. Upcase returns the uppercase version of its argument C. If its argument is a string, then the complete string is converted to uppercase. The type of the returned value is the same as the type of the argument.
function upcase(const s : shortstring): shortstring;

/// Return lowercase version of a string. Lowercase returns the lowercase version of its argument C. If its argument is a string, then the complete string is converted to lowercase. The type of the returned value is the same as the type of the argument.
function lowercase(c : AnsiChar): AnsiChar;

/// Return lowercase version of a string. Lowercase returns the lowercase version of its argument C. If its argument is a string, then the complete string is converted to lowercase. The type of the returned value is the same as the type of the argument.
function lowercase(const s : shortstring): shortstring;

/// Convert integer value to string with hexadecimal representation.
function hexstr(val : longint;cnt : byte): shortstring;

/// Convert integer to a string with octal representation.
function octstr(val : longint;cnt : byte): shortstring;

/// Convert integer to string with binary representation.
function binstr(val : longint;cnt : byte): shortstring;

/// Convert integer value to string with hexadecimal representation.
function hexstr(val : int64;cnt : byte): shortstring;

/// Convert integer to a string with octal representation.
function octstr(val : int64;cnt : byte): shortstring;

/// Convert integer to string with binary representation.
function binstr(val : int64;cnt : byte): shortstring;

/// Convert integer value to string with hexadecimal representation.
function hexStr(Val:qword;cnt:byte): shortstring;

/// Convert integer to a string with octal representation.
function OctStr(Val:qword;cnt:byte): shortstring;

/// Convert integer to string with binary representation.
function binStr(Val:qword;cnt:byte): shortstring;

/// Convert integer value to string with hexadecimal representation.
function hexstr(val : pointer): shortstring;

/// Return a string of spaces.
function space(b : byte): shortstring;

/// Compare 2 shortstrings. ShortCompareText compares two shortstrings, S1 and S2, and returns the following result:
function ShortCompareText(const S1, S2: shortstring): SizeInt;

/// Search for a character in a memory range.
function IndexChar(Const buf;len:SizeInt;b:AnsiChar): SizeInt;

/// Search for a character in a memory range.
function IndexChar(const buf; len: SizeInt; b: widechar): SizeInt;

/// compare 2 memory buffers character per character. CompareChar compares two memory regions buf1,buf2 on a character-per-character basis for a total of len characters.
function CompareChar(Const buf1,buf2;len:SizeInt): SizeInt;

/// Return high byte/word/nibble of value. Hi returns the high nibble, byte or word or longword from X, depending on the size of X.
function Hi(b : byte): byte;

/// Return low nibble/byte/word of value. Lo returns the low nibble, byte or word or longword from X, depending on the size of X.
function Lo(b : byte): byte;

/// Swap high and low bytes/words of a variable.
function Swap(X : Word): Word;

/// Swap high and low bytes/words of a variable.
function Swap(X : Integer): Integer;

/// Swap high and low bytes/words of a variable.
function Swap(X : Longint): Longint;

/// Swap high and low bytes/words of a variable.
function Swap(X : Cardinal): Cardinal;

/// Swap high and low bytes/words of a variable.
function Swap(X : QWord): QWord;

/// Swap high and low bytes/words of a variable.
function Swap(X : Int64): Int64;

/// Generate random number. Random returns a random number larger or equal to 0 and strictly less than L. For negative values of L the behaviour is undefined. If the argument L is omitted, a Real number between 0 and 1 is returned (0 included, 1 excluded).
function random(l:longint): longint;

/// Generate random number. Random returns a random number larger or equal to 0 and strictly less than L. For negative values of L the behaviour is undefined. If the argument L is omitted, a Real number between 0 and 1 is returned (0 included, 1 excluded).
function random(l:int64): int64;

/// Generate random number. Random returns a random number larger or equal to 0 and strictly less than L. For negative values of L the behaviour is undefined. If the argument L is omitted, a Real number between 0 and 1 is returned (0 included, 1 excluded).
function random(): extended;

/// Generate random number. Random returns a random number larger or equal to 0 and strictly less than L. For negative values of L the behaviour is undefined. If the argument L is omitted, a Real number between 0 and 1 is returned (0 included, 1 excluded).
function random(l: word): word;

/// Generate random number. Random returns a random number larger or equal to 0 and strictly less than L. For negative values of L the behaviour is undefined. If the argument L is omitted, a Real number between 0 and 1 is returned (0 included, 1 excluded).
function random(l: longint): longint;

/// Return code segment.
function CSeg(): Word;

/// Return data segment.
function DSeg(): Word;

/// Return stack segment register value.
function SSeg(): Word;

/// Top location of the stack.
function StackTop(): pointer;

/// Get Program Counter address.
function get_pc_addr(): codepointer;

/// Return caller stack information.
procedure get_caller_stackinfo(var framebp : pointer; var addr : codepointer);

/// Thread-safe decrement.
function InterLockedDecrement(var Target: pointer): pointer;

/// Thread-safe increment.
function InterLockedIncrement(var Target: pointer): pointer;

/// Exchange 2 integers in a thread-safe way.
function InterLockedExchange(var Target: pointer; Source : pointer): pointer;

/// Thread-safe add and exchange of 2 values.
function InterLockedExchangeAdd(var Target: pointer; Source : pointer): pointer;

/// Conditional exchange.
function InterLockedCompareExchange(var Target: pointer; NewValue: pointer; Comperand: pointer): pointer;

/// Compare pointers in an atomic operation.
function InterLockedCompareExchangePointer(var Target: pointer; NewValue: pointer; Comperand: pointer): pointer;

/// Return result of last file IO operation.
function IOResult(): Word;

/// Get the current Thread ID.
function GetThreadID(): TThreadID;

/// Flush all standard IO file descriptors.
procedure SysFlushStdIO();

/// Stop program execution. Halt stops program execution and returns control to the calling program. The optional argument Errnum specifies an exit value. If omitted, zero is returned.
procedure Halt(ErrNum: TExitCode);

/// Format an address suitable for inclusion in a backtrace.
function SysBackTraceStr(Addr: CodePointer): ShortString;

/// Return stack trace.
function CaptureBacktrace(skipframes,count:sizeint;frames:PCodePointer): sizeint;

/// Generate a run-time error.
procedure RunError(w : word);

/// Generate a run-time error.
procedure RunError();

/// Stop program execution. Halt stops program execution and returns control to the calling program. The optional argument Errnum specifies an exit value. If omitted, zero is returned.
procedure Halt();

/// Generate run-time error.
procedure Error(RunTimeError : TRunTimeError);

/// Dump stack to the given text file.
procedure dump_stack(var f : text;fp : Pointer; addr : CodePointer);

/// Dump stack to the given text file.
procedure dump_stack(var f: text; skipframes: longint);

/// Create backtrace.
procedure DumpExceptionBackTrace(var f:text);

/// Add an exit procedure to the exit procedure chain.
procedure AddExitProc(Proc: TProcedure);

/// Concert an array of string to an array of null-terminated strings.
function ArrayStringToPPchar(const S:Array of AnsiString;reserveentries:Longint): ppansichar;

/// Split string in list of null-terminated strings. StringToPPChar splits the string S in words, replacing any whitespace with zero characters. It returns a pointer to an array of pchars that point to the first letters of the words in S. This array is terminated by a Nil pointer.
function StringToPPChar(Var S:AnsiString;ReserveEntries:integer): ppansichar;

/// Split string in list of null-terminated strings. StringToPPChar splits the string S in words, replacing any whitespace with zero characters. It returns a pointer to an array of pchars that point to the first letters of the words in S. This array is terminated by a Nil pointer.
function StringToPPChar(S: PAnsiChar;ReserveEntries:integer): ppansichar;

/// Standard Assert failure implementation.
procedure SysAssert(Const Msg,FName:Shortstring;LineNo:Longint;ErrorAddr:Pointer);

/// Create a new directory. Mkdir creates a new directory S.
procedure MkDir(Const s: RawByteString);

/// Remove directory when empty.
procedure RmDir(Const s: RawByteString);

/// Change current working directory.
procedure ChDir(Const s: RawByteString);

/// Return the current directory.
procedure getdir(drivenr:byte;Var dir:rawbytestring);

/// Create a new directory. Mkdir creates a new directory S.
procedure MkDir(Const s: shortstring);

/// Remove directory when empty.
procedure RmDir(Const s: shortstring);

/// Change current working directory.
procedure ChDir(Const s: shortstring);

/// Return the current directory.
procedure getdir(drivenr:byte;Var dir:shortstring);

/// Create a new directory. Mkdir creates a new directory S.
procedure MkDir(Const s: UnicodeString);

/// Remove directory when empty.
procedure RmDir(Const s: UnicodeString);

/// Change current working directory.
procedure ChDir(Const s: UnicodeString);

/// Return the current directory.
procedure getdir(drivenr:byte;Var dir:unicodestring);

/// System CTRL-C handler.
function SysSetCtrlBreakHandler(Handler: TCtrlBreakHandler): TCtrlBreakHandler;

/// Fill memory region with 16-bit pattern.
procedure FillWord(var x;count:SizeInt;Value:Word);

/// Fill memory region with 32-bit pattern.
procedure FillDWord(var x;count:SizeInt;value:DWord);

/// Search for a character in a memory range.
function IndexChar(const buf;len:SizeInt;b:widechar): SizeInt;

/// Prefetch a memory location.
procedure Prefetch(const mem);

/// Return low nibble/byte/word of value. Lo returns the low nibble, byte or word or longword from X, depending on the size of X.
function Lo(B: Byte): Byte;

/// Return low nibble/byte/word of value. Lo returns the low nibble, byte or word or longword from X, depending on the size of X.
function Lo(i : Integer): byte;

/// Return low nibble/byte/word of value. Lo returns the low nibble, byte or word or longword from X, depending on the size of X.
function Lo(w : Word): byte;

/// Return low nibble/byte/word of value. Lo returns the low nibble, byte or word or longword from X, depending on the size of X.
function Lo(l : Longint): Word;

/// Return low nibble/byte/word of value. Lo returns the low nibble, byte or word or longword from X, depending on the size of X.
function Lo(l : DWord): Word;

/// Return low nibble/byte/word of value. Lo returns the low nibble, byte or word or longword from X, depending on the size of X.
function Lo(i : Int64): DWord;

/// Return low nibble/byte/word of value. Lo returns the low nibble, byte or word or longword from X, depending on the size of X.
function Lo(q : QWord): DWord;

/// Return high byte/word/nibble of value. Hi returns the high nibble, byte or word or longword from X, depending on the size of X.
function Hi(i : Integer): byte;

/// Return high byte/word/nibble of value. Hi returns the high nibble, byte or word or longword from X, depending on the size of X.
function Hi(w : Word): byte;

/// Return high byte/word/nibble of value. Hi returns the high nibble, byte or word or longword from X, depending on the size of X.
function Hi(l : Longint): Word;

/// Return high byte/word/nibble of value. Hi returns the high nibble, byte or word or longword from X, depending on the size of X.
function Hi(l : DWord): Word;

/// Return high byte/word/nibble of value. Hi returns the high nibble, byte or word or longword from X, depending on the size of X.
function Hi(i : Int64): DWord;

/// Return high byte/word/nibble of value. Hi returns the high nibble, byte or word or longword from X, depending on the size of X.
function Hi(q : QWord): DWord;

/// Return aligned version of an address.
function Align(Addr : PtrUInt; Alignment : PtrUInt): PtrUInt;

/// Return aligned version of an address.
function Align(Addr : Pointer; Alignment : PtrUInt): Pointer;

/// Generate random number. Random returns a random number larger or equal to 0 and strictly less than L. For negative values of L the behaviour is undefined. If the argument L is omitted, a Real number between 0 and 1 is returned (0 included, 1 excluded).
function Random(l:word): word;

/// Initialize random number generator. Randomize initializes the random number generator of Free Pascal, by giving a value to Randseed, calculated with the system clock.
procedure Randomize();

/// Calculate absolute value.
function Abs(l:Int64): Int64;

/// Calculate the square of a value.
function Sqr(l:Int64): Int64;

/// Calculate the square of a value.
function Sqr(l:QWord): QWord;

/// 8-bit Shift Arithmetic Right.
function SarShortint(Const AValue : Shortint): Shortint;

/// 8-bit Shift Arithmetic Right.
function SarShortint(Const AValue : Shortint;Shift : Byte): Shortint;

/// 8-bit Shift Arithmetic Right.
function SarShortint(Const AValue : Shortint;const Shift : Byte = 1): Shortint;

/// 16-bit Shift Arithmetic Right.
function SarSmallint(Const AValue : Smallint): Smallint;

/// 16-bit Shift Arithmetic Right.
function SarSmallint(Const AValue : Smallint;Shift : Byte): Smallint;

/// 16-bit Shift Arithmetic Right.
function SarSmallint(Const AValue : Smallint;const Shift : Byte = 1): Smallint;

/// 32-bit Shift Arithmetic Right.
function SarLongint(Const AValue : Longint): Longint;

/// 32-bit Shift Arithmetic Right.
function SarLongint(Const AValue : Longint;Shift : Byte): Longint;

/// 32-bit Shift Arithmetic Right.
function SarLongint(Const AValue : Longint;const Shift : Byte = 1): Longint;

/// 64-bit Shift Arithmetic Right.
function SarInt64(Const AValue : Int64): Int64;

/// 64-bit Shift Arithmetic Right.
function SarInt64(Const AValue : Int64;Shift : Byte): Int64;

/// Return the position of the rightmost set bit in a 16-bit value. BsfWord scans the word AValue, starting at position 0 (rightmost position) , and returns the index of the first set bit. The position is measured from the 0-th, rightmost bit.
function BsfWord(Const AValue: Word): cardinal;

/// Return the position of the leftmost set bit in a 16-bit value. BsrWord scans the word AValue, starting at the leftmost position and working towards position 0, and returns the index of the first set bit. The position is measured from the 0-th, rightmost bit.
function BsrWord(Const AValue: Word): cardinal;

/// Return the position of the rightmost set bit in a 32-bit value. BsfDWord scans the DWord AValue, starting at position 0 (rightmost position) , and returns the index of the first set bit. The position is measured from the 0-th, rightmost bit.
function BsfDWord(Const AValue : DWord): cardinal;

/// Return the position of the leftmost set bit in a 32-bit value. BsrDWord scans the DWord AValue, starting at the leftmost position and working towards position 0, and returns the index of the first set bit. The position is measured from the 0-th, rightmost bit.
function BsrDWord(Const AValue : DWord): cardinal;

/// Return the position of the rightmost set bit in a 64-bit value. BsfQWord scans the QWord AValue, starting at position 0 (rightmost position) , and returns the index of the first set bit. The position is measured from the 0-th, rightmost bit.
function BsfQWord(Const AValue : QWord): cardinal;

/// Return the position of the leftmost set bit in a 64-bit value. BsfQWord scans the QWord AValue, starting at the leftmost position and working towards position 0, and returns the index of the first set bit. The position is measured from the 0-th, rightmost bit.
function BsrQWord(Const AValue : QWord): cardinal;

/// Length of a null-terminated string.
function StrLen(p:PAnsiChar): sizeint;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const substr:shortstring;const s:shortstring; Offset: Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(C:AnsiChar;const s:shortstring; Offset: Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const Substr : ShortString; const Source : RawByteString; Offset: Sizeint = 1): SizeInt;

/// Convert a string to all uppercase. Upcase returns the uppercase version of its argument C. If its argument is a string, then the complete string is converted to uppercase. The type of the returned value is the same as the type of the argument.
function UpCase(const s:shortstring): shortstring;

/// Return lowercase version of a string. Lowercase returns the lowercase version of its argument C. If its argument is a string, then the complete string is converted to lowercase. The type of the returned value is the same as the type of the argument.
function LowerCase(const s:shortstring): shortstring;

/// Return a string of spaces.
function Space(b:byte): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:Longint;cnt:byte): shortstring;

/// Convert integer to a string with octal representation.
function OctStr(Val:Longint;cnt:byte): shortstring;

/// Convert integer to string with binary representation.
function BinStr(Val:Longint;cnt:byte): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:int64;cnt:byte): shortstring;

/// Convert integer to a string with octal representation.
function OctStr(Val:int64;cnt:byte): shortstring;

/// Convert integer to string with binary representation.
function BinStr(Val:int64;cnt:byte): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:NearPointer): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:NearCsPointer): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:NearDsPointer): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:NearEsPointer): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:NearSsPointer): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:NearFsPointer): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:NearGsPointer): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:FarPointer): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:HugePointer): shortstring;

/// Convert integer value to string with hexadecimal representation.
function HexStr(Val:Pointer): shortstring;

/// Convert byte value to character value. Chr returns the character which has ASCII value X.
function Chr(b : byte): AnsiChar;

/// Convert a string to all uppercase. Upcase returns the uppercase version of its argument C. If its argument is a string, then the complete string is converted to uppercase. The type of the returned value is the same as the type of the argument.
function UpCase(c:AnsiChar): AnsiChar;

/// Return lowercase version of a string. Lowercase returns the lowercase version of its argument C. If its argument is a string, then the complete string is converted to lowercase. The type of the returned value is the same as the type of the argument.
function LowerCase(c:AnsiChar): AnsiChar;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const substr : shortstring;c:Ansichar; Offset: Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const Substr : RawByteString; const Source : RawByteString; Offset: Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(c : AnsiChar; const s : RawByteString; Offset: Sizeint = 1): SizeInt;

/// Get the code page of a string.
function StringCodePage(const S : RawByteString): TSystemCodePage;

/// Get the character size of a string.
function StringElementSize(const S : RawByteString): Word;

/// Get the reference count of a string.
function StringRefCount(const S : RawByteString): SizeInt;

/// Rename file on disk.
procedure Rename(var f:File;const s : ShortString);

/// Rename file on disk.
procedure Rename(var f:File;const s : UnicodeString);

/// Rename file on disk.
procedure Rename(var f:File;const s : RawByteString);

/// Delete a file from disk.
procedure Erase(var f:File);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:TypedFile;const Name:shortstring);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:TypedFile;const p:PAnsiChar);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:TypedFile;const c:AnsiChar);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:TypedFile;const Name:unicodestring);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:TypedFile;const Name:rawbytestring);

/// Open file for reading. Reset opens a file F for reading. F can be any file type. If F is a text file, or refers to standard I/O (e.g : '') then it is opened read-only, otherwise it is opened using the mode specified in .
procedure Reset(var f : TypedFile);

/// Open file for writing.
procedure Rewrite(var f : TypedFile);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const s:shortstring);

/// Rename file on disk.
procedure Rename(var t:Text;const s:shortstring);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const p:PAnsiChar);

/// Rename file on disk.
procedure Rename(var t:Text;const p:PAnsiChar);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const c:AnsiChar);

/// Rename file on disk.
procedure Rename(var t:Text;const c:AnsiChar);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const s:unicodestring);

/// Rename file on disk.
procedure Rename(var t:Text;const s:unicodestring);

/// Rename file on disk.
procedure Rename(var t:Text;const s:rawbytestring);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const s:rawbytestring);

/// Close a file.
procedure Close(var t:Text);

/// Open file for writing.
procedure Rewrite(var t:Text);

/// Open file for reading. Reset opens a file F for reading. F can be any file type. If F is a text file, or refers to standard I/O (e.g : '') then it is opened read-only, otherwise it is opened using the mode specified in .
procedure Reset(var t:Text);

/// Open a file in append mode.
procedure Append(var t:Text);

/// Write file buffers to disk.
procedure Flush(var t:Text);

/// Delete a file from disk.
procedure Erase(var t:Text);

/// Check for end of file. Eof returns True if the file-pointer has reached the end of the file, or if the file is empty. In all other cases Eof returns False. If no file F is specified, standard input is assumed.
function EOF(var t:Text): Boolean;

/// Check for end of file. Eof returns True if the file-pointer has reached the end of the file, or if the file is empty. In all other cases Eof returns False. If no file F is specified, standard input is assumed.
function EOF(): Boolean;

/// Check for end of line.
function EOLn(var t:Text): Boolean;

/// Check for end of line.
function EOLn(): Boolean;

/// Set file position to end of line.
function SeekEOLn(var t:Text): Boolean;

/// Set file position to end of file. SeekEof returns True is the file-pointer is at the end of the file. It ignores all whitespace. Calling this function has the effect that the file-position is advanced until the first non-whitespace character or the end-of-file marker is reached.
function SeekEOF(var t:Text): Boolean;

/// Set file position to end of line.
function SeekEOLn(): Boolean;

/// Set file position to end of file. SeekEof returns True is the file-pointer is at the end of the file. It ignores all whitespace. Calling this function has the effect that the file-position is advanced until the first non-whitespace character or the end-of-file marker is reached.
function SeekEOF(): Boolean;

/// Set size of text file internal buffer.
procedure SetTextBuf(var f:Text; var Buf);

/// Set size of text file internal buffer.
procedure SetTextBuf(var f:Text; var Buf; Size:SizeInt);

/// Set the end-of-line character for the given text file.
procedure SetTextLineEnding(var f:Text; Ending:shortstring);

/// Get the codepage used in a text file.
function GetTextCodePage(var T: Text): TSystemCodePage;

/// Set the codepage used in a text file.
procedure SetTextCodePage(var T: Text; CodePage: TSystemCodePage);

/// Change current working directory.
procedure ChDir(const s:shortstring);

/// Create a new directory. Mkdir creates a new directory S.
procedure MkDir(const s:shortstring);

/// Remove directory when empty.
procedure RmDir(const s:shortstring);

/// Change current working directory.
procedure ChDir(const s:rawbytestring);

/// Create a new directory. Mkdir creates a new directory S.
procedure MkDir(const s:rawbytestring);

/// Remove directory when empty.
procedure RmDir(const s:rawbytestring);

/// Return the current directory.
procedure GetDir(drivenr:byte;var dir: rawbytestring);

/// Change current working directory.
procedure ChDir(const s:unicodestring);

/// Create a new directory. Mkdir creates a new directory S.
procedure MkDir(const s:unicodestring);

/// Remove directory when empty.
procedure RmDir(const s:unicodestring);

/// Return the current directory.
procedure GetDir(drivenr:byte;var dir: unicodestring);

/// Return the address of the caller.
function get_caller_addr(framebp:pointer;addr:pointer=nil): pointer;

/// Return the frame pointer of the caller.
function get_caller_frame(framebp:pointer;addr:pointer=nil): pointer;

/// Return the current frame.
function get_frame(): pointer;

/// Return the address of the caller.
function get_caller_addr(framebp:pointer;addr:codepointer=nil): codepointer;

/// Return the frame pointer of the caller.
function get_caller_frame(framebp:pointer;addr:codepointer=nil): pointer;

/// Return current stack pointer.
function SPtr(): Pointer;

/// Get the current process ID.
function GetProcessID(): SizeUInt;

/// Exchange 2 integers in a thread-safe way.
function InterlockedExchange(var Target: Pointer;Source : Pointer): Pointer;

/// Thread-safe add and exchange of 2 values.
function InterlockedExchangeAdd(var Target: Pointer;Source : Pointer): Pointer;

/// Thread-safe increment.
function InterlockedIncrement(var Target: word): word;

/// Thread-safe decrement.
function InterlockedDecrement(var Target: word): word;

/// Exchange 2 integers in a thread-safe way.
function InterlockedExchange(var Target: word;Source : word): word;

/// Thread-safe add and exchange of 2 values.
function InterlockedExchangeAdd(var Target: word;Source : word): word;

/// Conditional exchange.
function InterlockedCompareExchange(var Target: word; NewValue: word; Comperand: word): word;

/// Thread-safe increment.
function InterlockedIncrement(var Target: cardinal): cardinal;

/// Thread-safe decrement.
function InterlockedDecrement(var Target: cardinal): cardinal;

/// Exchange 2 integers in a thread-safe way.
function InterlockedExchange(var Target: cardinal;Source : cardinal): cardinal;

/// Thread-safe add and exchange of 2 values.
function InterlockedExchangeAdd(var Target: cardinal;Source : cardinal): cardinal;

/// Conditional exchange.
function InterlockedCompareExchange(var Target: cardinal; NewValue: cardinal; Comperand: cardinal): cardinal;

/// Return number of command-line parameters passed to the program.
function ParamCount(): Longint;

/// Return value of a command-line argument. Paramstr returns the L-th command-line argument. L must be between 0 and Paramcount, these values included. The zeroth argument is the path and file name with which the program was started.
function ParamStr(l:Longint): shortstring;

/// Dump stack to the given text file.
procedure Dump_Stack(var f : text;fp:pointer;addr : codepointer = nil);

/// Dump stack to the given text file.
procedure Dump_Stack(var f : text;skipframes : longint);

/// Generate a run-time error.
procedure RunError(w:Word);

/// Stop program execution. Halt stops program execution and returns control to the calling program. The optional argument Errnum specifies an exit value. If omitted, zero is returned.
procedure Halt(errnum:TExitCode);

/// Add an exit procedure to the exit procedure chain.
procedure AddExitProc(Proc:TProcedure);

/// Initialize standard input and output.
procedure SysInitStdIO();

/// Generate an abstract error.
procedure AbstractError();

/// Empty method alias.
procedure EmptyMethod();

/// Format an address suitable for inclusion in a backtrace.
function SysBacktraceStr(Addr:CodePointer): ShortString;

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const s : UnicodeString);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const s: RawByteString);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const s: ShortString);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const p: PAnsiChar);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out t:Text;const c: AnsiChar);

/// Close a file.
procedure Close(var t : Text);

/// Open file for writing.
procedure Rewrite(var t : Text);

/// Open file for reading. Reset opens a file F for reading. F can be any file type. If F is a text file, or refers to standard I/O (e.g : '') then it is opened read-only, otherwise it is opened using the mode specified in .
procedure Reset(var t : Text);

/// Open a file in append mode.
procedure Append(var t : Text);

/// Write file buffers to disk.
procedure Flush(var t : Text);

/// Rename file on disk.
procedure Rename(var t : Text;const s : unicodestring);

/// Rename file on disk.
procedure Rename(var t : Text;const s : rawbytestring);

/// Rename file on disk.
procedure Rename(var t : Text;const s : ShortString);

/// Rename file on disk.
procedure Rename(var t : Text;const c : AnsiChar);

/// Check for end of file. Eof returns True if the file-pointer has reached the end of the file, or if the file is empty. In all other cases Eof returns False. If no file F is specified, standard input is assumed.
function Eof(Var t: Text): Boolean;

/// Set file position to end of file. SeekEof returns True is the file-pointer is at the end of the file. It ignores all whitespace. Calling this function has the effect that the file-position is advanced until the first non-whitespace character or the end-of-file marker is reached.
function SeekEof(Var t : Text): Boolean;

/// Set file position to end of line.
function SeekEoln(Var t : Text): Boolean;

/// Set size of text file internal buffer.
procedure SetTextBuf(Var F : Text; Var Buf; Size : SizeInt);

/// Set the end-of-line character for the given text file.
procedure SetTextLineEnding(Var f:Text; Ending: shortstring);

/// Return the number of cores on the system.
function GetCPUCount(): LongWord;

/// Initialize a thread.
procedure InitThread(stklen:SizeUInt);

/// End the current thread.
procedure DoneThread();

/// Initialize a thread.
procedure InitThread();

/// Start a new thread.
function BeginThread(ThreadFunction : tthreadfunc): TThreadHandle;

/// Start a new thread.
function BeginThread(ThreadFunction : tthreadfunc;p : pointer): TThreadHandle;

/// Start a new thread.
function BeginThread(ThreadFunction : tthreadfunc;p : pointer;var ThreadId : TThreadID): TThreadHandle;

/// Start a new thread.
function BeginThread(ThreadFunction : tthreadfunc;p : pointer; var ThreadId : TThreadID; const stacksize: SizeUInt): TThreadHandle;

/// Start a new thread.
function BeginThread(ThreadFunction : tthreadfunc;p : pointer; var ThreadId : TThreadID; Suspended : Boolean; const stacksize: SizeUInt): TThreadHandle;

/// End the current thread. EndThread ends the current thread. If ExitCode is supplied, it is returned as the exit code for the thread to a function waiting for the thread to terminate (). If it is omitted, zero is used.
procedure EndThread();

/// Start a new thread.
function BeginThread(sa : Pointer;stacksize : SizeUInt; ThreadFunction : tthreadfunc;p : pointer;creationFlags : dword; var ThreadId : TThreadID): TThreadHandle;

/// Flush all standard files.
procedure FlushThread();

/// End the current thread. EndThread ends the current thread. If ExitCode is supplied, it is returned as the exit code for the thread to a function waiting for the thread to terminate (). If it is omitted, zero is used.
procedure EndThread(ExitCode : DWord);

/// Suspend a running thread. SuspendThread suspends a running thread. The thread is identified with it's handle or ID threadHandle.
function SuspendThread(threadHandle : TThreadHandle): dword;

/// Resume a suspended thread. ResumeThread causes a suspended thread (using ) to resume it's execution. The thread is identified with it's handle or ID threadHandle. This function is only usable on windows, it will return an error value on linux.
function ResumeThread(threadHandle : TThreadHandle): dword;

/// Close a thread and free up resources used by the thread.
function CloseThread(threadHandle : TThreadHandle): dword;

/// Signal possibility of thread switch. ThreadSwitch signals the operating system that the thread should be suspended and that another thread should be executed.
procedure ThreadSwitch();

/// Kill a running thread. KillThread causes a running thread to be aborted. The thread is identified by it's handle or ID threadHandle.
function KillThread(threadHandle : TThreadHandle): dword;

/// Wait for a thread to terminate. WaitForThreadTerminate waits for a thread to finish its execution. The thread is identified by it's handle or ID threadHandle. If the thread does not exit within TimeoutMs milliseconds, the function will return with an error value.
function WaitForThreadTerminate(threadHandle : TThreadHandle; TimeoutMs : longint): dword;

/// Set the priority of a thread.
function ThreadSetPriority(threadHandle : TThreadHandle; Prio: longint): boolean;

/// Return the priority of a thread.
function ThreadGetPriority(threadHandle : TThreadHandle): longint;

/// Return the id of the currently running thread.
function GetCurrentThreadId(): TThreadID;

/// Set the debug name for a thread.
procedure SetThreadDebugName(threadHandle: TThreadID; const ThreadName: AnsiString);

/// Set the debug name for a thread.
procedure SetThreadDebugName(threadHandle: TThreadID; const ThreadName: UnicodeString);

/// Initialize a critical section. InitCriticalSection initializes a critical section CS for use. Before using a critical section with or the critical section should be initialized with InitCriticalSection.
procedure InitCriticalSection(out cs : TRTLCriticalSection);

/// Clean up a critical section.
procedure DoneCriticalSection(var cs : TRTLCriticalSection);

/// Enter a critical section.
procedure EnterCriticalSection(var cs : TRTLCriticalSection);

/// Try entering a critical section.
function TryEnterCriticalSection(var cs : TRTLCriticalSection): longint;

/// Leave a critical section. LeaveCriticalSection signals that the current thread is exiting the critical section CS it has entered with .
procedure LeaveCriticalSection(var cs : TRTLCriticalSection);

/// Return the current thread manager. GetThreadManager returns the currently used thread manager in TM.
function GetThreadManager(Out TM : TThreadManager): Boolean;

/// Set the thread manager, optionally return the current thread manager. SetThreadManager sets the thread manager to NewTM. If OldTM is given, SetThreadManager uses it to return the previously used thread manager.
function SetThreadManager(Const NewTM : TThreadManager; Out OldTM : TThreadManager): Boolean;

/// Set the thread manager, optionally return the current thread manager. SetThreadManager sets the thread manager to NewTM. If OldTM is given, SetThreadManager uses it to return the previously used thread manager.
function SetThreadManager(Const NewTM : TThreadManager): Boolean;

/// Obsolete. Don't use.
function BasicEventCreate(EventAttributes : Pointer; AManualReset,InitialState : Boolean;const Name : ansistring): pEventState;

/// Obsolete. Don't use.
procedure BasicEventDestroy(state:peventstate);

/// Obsolete. Don't use.
procedure BasicEventResetEvent(state:peventstate);

/// Obsolete. Don't use.
procedure BasicEventSetEvent(state:peventstate);

/// Obsolete. Don't use.
function BasicEventWaitFor(Timeout : Cardinal;state:peventstate;FUseComWait : Boolean=False): longint;

/// Create a new RTL event. RTLEventCreate creates and initializes a new RTL event. RTL events are used to notify other threads that a certain condition is met, and to notify other threads of condition changes (conditional variables).
function RTLEventCreate(): PRTLEvent;

/// Destroy a RTL Event.
procedure RTLeventDestroy(state:pRTLEvent);

/// Notify threads of the event.
procedure RTLeventSetEvent(state:pRTLEvent);

/// Reset an event.
procedure RTLeventResetEvent(state:pRTLEvent);

/// Wait for an event. RTLeventWaitFor suspends the thread till the event occurs. The event will occur when another thread calls on State.
procedure RTLeventWaitFor(state:pRTLEvent);

/// Wait for an event. RTLeventWaitFor suspends the thread till the event occurs. The event will occur when another thread calls on State.
function RTLeventWaitFor(state:pRTLEvent;timeout : longint): Boolean;

/// Clear the threadmanager.
procedure SetNoThreadManager();

/// Initialize threadvars.
procedure InitThreadVars(RelocProc : TRelocateThreadVarHandler);

/// Start a new thread.
function BeginThread(ThreadFunction : tthreadfunc;p : pointer; var ThreadId : TThreadID): TThreadHandle;

/// Start a new thread.
function BeginThread(ThreadFunction : tthreadfunc;p : pointer; var ThreadId : TThreadID; Suspended : Boolean; const stacksize: SizeUInt = DefaultStackSize): TThreadHandle;

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:TypedFile;const Name: UnicodeString);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:TypedFile;const Name: RawByteString);

/// Assign a name to a file. Assign assigns a name to F, which can be any file type. This call doesn't open the file, it just assigns a name to a file variable, and marks the file as closed.
procedure Assign(out f:TypedFile;const Name: ShortString);

/// Make sure reference count of string is 1.
procedure UniqueString(Var S : UnicodeString);

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(Const Substr : UnicodeString; Const Source : UnicodeString; Offset: Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(c : AnsiChar; Const s : UnicodeString; Offset: Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(c : UnicodeChar; Const s : UnicodeString; Offset: Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const c : RawByteString; Const s : UnicodeString; Offset: Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const c : UnicodeString; Const s : RawByteString; Offset: Sizeint = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const c : ShortString; Const s : UnicodeString; Offset: Sizeint = 1): SizeInt;

/// Return a string consisting of 1 character repeated N times. StringOfChar creates a new String of length l and fills it with the character c.
function StringOfChar(c : Unicodechar;l : SizeInt): UnicodeString;

/// Convert a string to all uppercase. Upcase returns the uppercase version of its argument C. If its argument is a string, then the complete string is converted to uppercase. The type of the returned value is the same as the type of the argument.
function UpCase(const s : UnicodeString): UnicodeString;

/// Convert a string to all uppercase. Upcase returns the uppercase version of its argument C. If its argument is a string, then the complete string is converted to uppercase. The type of the returned value is the same as the type of the argument.
function UpCase(c:UnicodeChar): UnicodeChar;

/// Return lowercase version of a string. Lowercase returns the lowercase version of its argument C. If its argument is a string, then the complete string is converted to lowercase. The type of the returned value is the same as the type of the argument.
function LowerCase(const s : UnicodeString): UnicodeString;

/// Return lowercase version of a string. Lowercase returns the lowercase version of its argument C. If its argument is a string, then the complete string is converted to lowercase. The type of the returned value is the same as the type of the argument.
function LowerCase(c:UnicodeChar): UnicodeChar;

/// Convert a null-terminated array of widechar to an unicodestring.
function WideCharToString(S : PWideChar): UnicodeString;

/// Convert a string to an array of widechars.
function StringToWideChar(const Src : RawByteString;Dest : PWideChar;DestSize : SizeInt): PWideChar;

/// Convert a length-limited array of widechar to an unicodestring.
function WideCharLenToString(S : PWideChar;Len : SizeInt): UnicodeString;

/// Convert a length-limited array of widechar to an ansistring.
procedure WideCharLenToStrVar(Src : PWideChar;Len : SizeInt;out Dest : UnicodeString);

/// Convert a length-limited array of widechar to an ansistring.
procedure WideCharLenToStrVar(Src : PWideChar;Len : SizeInt;out Dest : AnsiString);

/// Convert a null-terminated array of widechar to an ansistring.
procedure WideCharToStrVar(S : PWideChar;out Dest : UnicodeString);

/// Convert a null-terminated array of widechar to an ansistring.
procedure WideCharToStrVar(S : PWideChar;out Dest : AnsiString);

/// Convert Unicode character to string. UnicodeCharToString converts a null-word-terminated array of Unicode characters in S to a Unicode string value. It simply calls with the length of the string S.
function UnicodeCharToString(S : PUnicodeChar): UnicodeString;

/// Convert an ansistring to a null-terminated array of Unicode characters. StringToUnicodeChar converts the ansistring S to a unicodestring and places the result in Dest. The size of the memory location pointed to by Dest must be given in DestSize. If the result string is longer than the available size, the result string will be truncated.
function StringToUnicodeChar(const Src : RawByteString;Dest : PUnicodeChar;DestSize : SizeInt): PUnicodeChar;

/// Convert a memory buffer with Unicode characters to a unicodestring. UnicodeCharLenToString converts the Unicode characters in buffer S with at most len bytes length, to a unicodestring and returns the result.
function UnicodeCharLenToString(S : PUnicodeChar;Len : SizeInt): UnicodeString;

/// Convert a memory buffer with Unicode characters to an ansistring. UnicodeCharLenToString converts the Unicode characters in buffer S with at most len bytes length, to an ansistring and returns the result in Dest
procedure UnicodeCharLenToStrVar(Src : PUnicodeChar;Len : SizeInt;out Dest : UnicodeString);

/// Convert a memory buffer with Unicode characters to an ansistring. UnicodeCharLenToString converts the Unicode characters in buffer S with at most len bytes length, to an ansistring and returns the result in Dest
procedure UnicodeCharLenToStrVar(Src : PUnicodeChar;Len : SizeInt;out Dest : AnsiString);

/// Convert a null-terminated memory buffer with Unicode characters to an ansistring. UnicodeCharLenToString converts the Unicode characters in buffer S up to the first null word, to an ansistring and returns the result in Dest
procedure UnicodeCharToStrVar(S : PUnicodeChar;out Dest : AnsiString);

/// Standard widestring manager callback.
procedure DefaultUnicode2AnsiMove(source:punicodechar;var dest:RawByteString;cp : TSystemCodePage;len:SizeInt);

/// Standard widestring manager callback.
procedure DefaultAnsi2UnicodeMove(source:pansichar;cp : TSystemCodePage;var dest:unicodestring;len:SizeInt);

/// Convert a unicode (UTF16) string to a UTF8 string
function UnicodeToUtf8(Dest: PAnsiChar; Source: PUnicodeChar; MaxBytes: SizeInt): SizeInt;

/// Convert a unicode (UTF16) string to a UTF8 string
function UnicodeToUtf8(Dest: PAnsiChar; MaxDestBytes: SizeUInt; Source: PUnicodeChar; SourceChars: SizeUInt): SizeUInt;

/// Convert a buffer with UTF-8 characters to widestring characters.
function Utf8ToUnicode(Dest: PUnicodeChar; Source: PAnsiChar; MaxChars: SizeInt): SizeInt;

/// Convert a buffer with UTF-8 characters to widestring characters.
function Utf8ToUnicode(Dest: PUnicodeChar; MaxDestChars: SizeUInt; Source: PAnsiChar; SourceBytes: SizeUInt): SizeUInt;

/// Convert a buffer with UTF-8 characters to widestring characters.
function Utf8ToUnicode(Dest: PUnicodeChar; MaxDestChars: SizeUInt; Source: PAnsiChar; SourceBytes: SizeUInt; IgnoreInvalid : Boolean): SizeUInt;

/// Convert a widestring or unicodestring to an UTF-8 encoded ansistring. UTF8Encode converts an ansistring or widestring S to the equivalent UTF-8 encoded Unicode string and returns this resulting string. It calls the low-level function to do the actual work.
function UTF8Encode(const s : RawByteString): RawByteString;

/// Convert a widestring or unicodestring to an UTF-8 encoded ansistring. UTF8Encode converts an ansistring or widestring S to the equivalent UTF-8 encoded Unicode string and returns this resulting string. It calls the low-level function to do the actual work.
function UTF8Encode(const s : UnicodeString): RawByteString;

/// Convert an UTF-8 encoded ansistring to a unicodestring. UTF8Decode converts the UTF-8 encoded ansistring S to a unicodestring and returns the resulting string. It calls the low-level function to do the actual work.
function UTF8Decode(const s : RawByteString): UnicodeString;

/// Convert UTF8 to Unicode String.
function UTF8ToString(const s : RawByteString): UnicodeString;

/// Convert UTF8 to Unicode String.
function UTF8ToString(const S: ShortString): unicodestring;

/// Convert UTF8 to Unicode String.
function UTF8ToString(const S: PAnsiChar): unicodestring;

/// Convert UTF8 to Unicode String.
function UTF8ToString(const S: array of AnsiChar): unicodestring;

/// Convert UTF8 to Unicode String.
function UTF8ToString(const S: array of Byte): unicodestring;

/// Convert a UTF-8 encoded Unicode string to an ansistring. Utf8ToAnsi converts an utf8-encode Unicode string to an ansistring. It converts the string to a widestring and then converts the widestring to an ansistring.
function Utf8ToAnsi(const s : RawByteString): RawByteString;

/// Convert a Unicode string to a UCS-4 string. UnicodeStringToUCS4String converts a Unicode string S to a UCS-4 encoded string, and returns the resulting string.
function UnicodeStringToUCS4String(const s : UnicodeString): UCS4String;

/// Convert a UCS-4 encoded string to a Unicode string. UCS4StringToUnicodeString converts the UCS-4 encoded string S to a Unicode string and returns the resulting string.
function UCS4StringToUnicodeString(const s : UCS4String): UnicodeString;

/// Convert a widestring to a UCS-4 encoded string.
function WideStringToUCS4String(const s : WideString): UCS4String;

/// Return a copy of the currently active widestring manager. GetWideStringManager returns a copy of the currently active widestring manager in Manager.
procedure GetWideStringManager(Out Manager : TUnicodeStringManager);

/// Set the widestring manager. SetWideStringManager sets the current widestring manager to New. Optionally, it returns the currently active widestring manager in Old.
procedure SetWideStringManager(Const New : TUnicodeStringManager);

/// Set the widestring manager. SetWideStringManager sets the current widestring manager to New. Optionally, it returns the currently active widestring manager in Old.
procedure SetWideStringManager(Const New : TUnicodeStringManager; Out Old: TUnicodeStringManager);

/// Return a copy of the currently active UnicodeString manager. GetUnicodeStringManager returns a copy of the currently active Unicode string manager in Manager.
procedure GetUnicodeStringManager(Out Manager : TUnicodeStringManager);

/// Set the unicodestring manager. SetUnicodeStringManager sets the current unicodestring manager to New. Optionally, it returns the currently active widestring manager in Old.
procedure SetUnicodeStringManager(Const New : TUnicodeStringManager);

/// Set the unicodestring manager. SetUnicodeStringManager sets the current unicodestring manager to New. Optionally, it returns the currently active widestring manager in Old.
procedure SetUnicodeStringManager(Const New : TUnicodeStringManager; Out Old: TUnicodeStringManager);

/// Get the character size of a string.
function StringElementSize(const S : UnicodeString): Word;

/// Get the reference count of a string.
function StringRefCount(const S : UnicodeString): SizeInt;

/// Get the code page of a string.
function StringCodePage(const S : UnicodeString): TSystemCodePage;

/// Convert string to encoding for use in single-byte file system API. ToSingleByteFileSystemEncodedFileName converts the argument (Str or Arr) to a single-byte string, encoded using the codepage used by the single-byte file system API.
function ToSingleByteFileSystemEncodedFileName(const Str: UnicodeString): RawByteString;

/// Convert string to encoding for use in single-byte file system API. ToSingleByteFileSystemEncodedFileName converts the argument (Str or Arr) to a single-byte string, encoded using the codepage used by the single-byte file system API.
function ToSingleByteFileSystemEncodedFileName(const arr: array of widechar): RawByteString;

/// Convert string to encoding for use in single-byte file system API. ToSingleByteFileSystemEncodedFileName converts the argument (Str or Arr) to a single-byte string, encoded using the codepage used by the single-byte file system API.
function ToSingleByteFileSystemEncodedFileName(const Str: RawByteString): RawByteString;

/// Get the character size of a string.
function StringElementSize(const S: UnicodeString): Word;

/// Get the reference count of a string.
function StringRefCount(const S: UnicodeString): SizeInt;

/// Get the code page of a string.
function StringCodePage(const S: UnicodeString): TSystemCodePage;

/// Convert UTF8 to Unicode String.
function UTF8ToString(const S: RawByteString): UnicodeString;

/// Redimension a variant array.
procedure VarArrayRedim(var A: Variant; HighBound: SizeInt);

/// Put a value in a single cell of a variant array. VarArrayPut puts Value in the variant array A at the location indicated by Indices. Thus the statement
procedure VarArrayPut(var A: Variant; const Value: Variant; const Indices: array of Longint);

/// Get a value from a single cell of a variant array. VarArrayGet returns the value in the variant array A at the location indicated by Indices. Thus the statement
function VarArrayGet(const A: Variant; const Indices: array of Longint): Variant;

/// Cast a variant to a certain type.
procedure VarCast(var dest : variant;const source : variant;vartype : longint);

/// Unassigned variant.
function Unassigned(): Variant;

/// Null variant.
function Null(): Variant;

/// Return the current variant manager.
procedure GetVariantManager(out VarMgr: TVariantManager);

/// Set the current variant manager.
procedure SetVariantManager(const VarMgr: TVariantManager);

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(c : AnsiChar; Const v : Variant): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(s : ShortString; Const v : Variant): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const a : AnsiString; Const v : Variant): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const w : WideString; Const v : Variant): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const w : UnicodeString; Const v : Variant): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const v : Variant; Const c : AnsiChar): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const v : Variant; Const s : ShortString): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const v : Variant; Const a : AnsiString): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const v : Variant; Const w : WideString): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const v : Variant; Const w : UnicodeString): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const v1 : Variant; Const v2 : Variant): SizeInt;

/// Make sure reference count of string is 1.
procedure UniqueString(Var S : WideString);

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(Const Substr : WideString; Const Source : WideString; Offset : SizeInt = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(c : AnsiChar; Const s : WideString; Offset : SizeInt = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(c : WideChar; Const s : WideString; Offset : SizeInt = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(c : WideChar; Const s : RawByteString; Offset : SizeInt = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const c : RawByteString; Const s : WideString; Offset : SizeInt = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const c : WideString; Const s : RawByteString; Offset : SizeInt = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const c : ShortString; Const s : WideString; Offset : SizeInt = 1): SizeInt;

/// Convert a string to all uppercase. Upcase returns the uppercase version of its argument C. If its argument is a string, then the complete string is converted to uppercase. The type of the returned value is the same as the type of the argument.
function UpCase(const s : WideString): WideString;

/// Standard implementation of Ansi to Widestring conversion routine.
procedure DefaultAnsi2WideMove(source:PAnsiChar;cp : TSystemCodePage;var dest:widestring;len:SizeInt);

/// Convert a widestring or unicodestring to an UTF-8 encoded ansistring. UTF8Encode converts an ansistring or widestring S to the equivalent UTF-8 encoded Unicode string and returns this resulting string. It calls the low-level function to do the actual work.
function UTF8Encode(const s : WideString): RawByteString;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const c : RawByteString; Const s : WideString;Offset : SizeInt = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const c : ShortString; Const s : WideString;Offset : SizeInt = 1): SizeInt;

/// Search for substring in a string. Pos returns the index of Substr (or character c)in S, if S contains Substr. In case Substr isn't found, 0 is returned. The search is case-sensitive. The character version uses an optimized version of the search algorithm.
function Pos(const c : WideString; Const s : RawByteString;Offset : SizeInt = 1): SizeInt;
