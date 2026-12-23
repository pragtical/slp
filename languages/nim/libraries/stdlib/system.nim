## Returns the binary zeros representation of the type `T`. It ignores default fields of an object.
func zeroDefault*(_: typedesc[T]): T
## Builtin `typeof` operation for accessing the type of an expression. Since version 0.20.0.
proc typeof*(x: untyped; mode = typeOfIter; modifierMode = CompatibleTypeModifiers): typedesc

## .. warning:: `unsafeAddr` is a deprecated alias for `addr`, use `addr` instead.
proc unsafeAddr*(x: T): ptr T

## Resets an object `obj` to its initial (binary zero) value to signify it was "moved" and to signify its destructor should do nothing and ideally be optimized away.
proc wasMoved*(obj: var T)
## Transfer a value out of the source variable, leaving the source in its moved-from state.
proc move*(x: var T): T
## Returns the highest possible value of an ordinal or enum type.
proc high*(x: T): T

## Returns the highest possible value of an ordinal or enum type.
proc high*(x: typedesc[T]): T

## Returns the highest possible index of a sequence `x`. ```nim var s = @[1, 2, 3, 4, 5, 6, 7] high(s) # => 6 for i in low(s)..high(s): echo s[i]
proc high*(x: openArray[T]): int

## Returns the highest possible index of an array `x`.
proc high*(x: array[I, T]): I

## Returns the highest possible index of an array type.
proc high*(x: typedesc[array[I, T]]): I

## Returns the highest possible index of a compatible string `x`. This is sometimes an O(n) operation.
proc high*(x: cstring): int

## Returns the highest possible index of a string `x`. ```nim var str = "Hello world!" high(str) # => 11 ```
proc high*(x: string): int
## Returns the lowest possible value of an ordinal or enum type.
proc low*(x: T): T

## Returns the lowest possible value of an ordinal or enum type.
proc low*(x: typedesc[T]): T

## Returns the lowest possible index of a sequence `x`. ```nim var s = @[1, 2, 3, 4, 5, 6, 7] low(s) # => 0 for i in low(s)..high(s): echo s[i]
proc low*(x: openArray[T]): int

## Returns the lowest possible index of an array `x`.
proc low*(x: array[I, T]): I

## Returns the lowest possible index of an array type.
proc low*(x: typedesc[array[I, T]]): I

## Returns the lowest possible index of a compatible string `x`.
proc low*(x: cstring): int

## Returns the lowest possible index of a string `x`. ```nim var str = "Hello world!" low(str) # => 0 ```
proc low*(x: string): int

## Creates a new object of type `T` and returns a safe (traced) reference to it in `a`.
proc unsafeNew*(a: var ref T, size: Natural)

## Returns the size of `x` in bytes.
proc sizeof*(x: T): int
## Return the alignment requirement in bytes of the supplied type or expression.
proc alignof*(x: T): int
## Compute the byte offset of a field relative to the beginning of its object.
template offsetOf*(t: typedesc[T]; member: untyped): int
## Compute the byte offset of a field relative to the beginning of its object.
template offsetOf*(value: T; member: untyped): int
## Returns the size of `x` in bytes.
proc sizeof*(x: typedesc): int

## Creates a new sequence of type `seq[T]` with length `len`.
proc newSeq*(s: var seq[T], len: Natural)

## Creates a new sequence of type `seq[T]` with length `len`.
proc newSeq*(len = 0.Natural): seq[T]
## Creates a new sequence of type `seq[T]` with length zero and capacity `cap`. Example: ``nim var x = newSeqOfCap[int](5) assert len(x) == 0 x.add(10) assert len(x) == 1 ``
proc newSeqOfCap*(cap: Natural): seq[T]

## Returns the length of an openArray.
func len*(x: TOpenArray): int

## Returns the length of a string.
func len*(x: string): int

## Returns the length of a compatible string. This is an O(n) operation except in js at runtime.
proc len*(x: cstring): int

## Returns the length of an array or an array type. This is roughly the same as `high(T)-low(T)+1`.
func len*(x: (type array)|array): int

## Returns the length of `x`.
func len*(x: seq[T]): int

## Returns the internal `int` value of `x`, including for enum with holes and distinct ordinal types.
func ord*(x: T): int

## Converts `u` to a `char`, same as `char(u)`.
func chr*(u: range[0..255]): char

## Checks if `value` is within the range of `s`; returns true if `value >= s.a and value <= s.b`. ```nim assert((1..3).contains(1) == true) assert((1..3).contains(2) == true) assert((1..3).contains(4) == false)
proc contains*(s: HSlice[U, V], value: W): bool

## Useful for `disarming` dangling pointers explicitly for `--newruntime`. Regardless of whether `--newruntime` is used or not this sets the pointer or callback `x` to `nil`. This is an experimental API!
template disarm*(x: typed)

## Generic compare proc.
proc cmp*(x, y: T): int

## Compare proc for strings. More efficient than the generic version.
proc cmp*(x, y: string): int

## Returns the default value of the type `T`. Contrary to `zeroDefault`, it takes default fields of an object into consideration.
proc default*(_: typedesc[T]): T

## Resets an object `obj` to its default value.
proc reset*(obj: var T)
## Sets the length of seq `s` to `newlen`. `T` may be any sequence type.
proc setLen*(s: var seq[T], newlen: Natural)
## Sets the length of seq `s` to `newlen`. `T` may be any sequence type.
proc setLen*(s: var string, newlen: Natural)
## Returns a new string of length `len`. One needs to fill the string character after character with the index operator `s[i]`.
proc newString*(len: Natural): string
## Returns a new string of length `0` but with capacity `cap`.
proc newStringOfCap*(cap: Natural): string

## Appends `y` to `x` in place. ```nim var tmp = "" tmp.add('a') tmp.add('b') assert(tmp == "ab")
proc add*(x: var string, y: char)

## Concatenates `x` and `y` in place.
proc add*(x: var string, y: string)

## Deletes the item at index `i` by putting `x[high(x)]` into position `i`.
proc del*(x: var seq[T], i: Natural)

## Inserts `item` into `x` at position `i`. ```nim var i = @[1, 3, 5] i.insert(99, 0) # i <- @[99, 1, 3, 5] ```
proc insert*(x: var seq[T], item: sink T, i = 0.Natural)
## Returns the highest possible value of an ordinal or enum type.
proc high*(T: typedesc[SomeFloat]): T

## Converts an integer `i` into a `float`. Same as `float(i)`.
proc toFloat*(i: int): float

## Same as `toFloat <#toFloat,int>`_ but for `BiggestInt` to `BiggestFloat`.
proc toBiggestFloat*(i: BiggestInt): BiggestFloat

## Converts a floating point number `f` into an `int`.
proc toInt*(f: float): int

## Same as `toInt <#toInt,float>`_ but for `BiggestFloat` to `BiggestInt`.
proc toBiggestInt*(f: BiggestFloat): BiggestInt
## Returns the absolute value of `x`.
proc abs*(x: T): T
## Returns the absolute value of `x`.
func abs*(x: int): int
## Returns the absolute value of `x`.
func abs*(x: int8): int8
## Returns the absolute value of `x`.
func abs*(x: int16): int16
## Returns the absolute value of `x`.
func abs*(x: int32): int32

## Returns the absolute value of `x`.
func abs*(x: int64): int64

## Swaps the values `a` and `b`.
proc swap*(a, b: var T)

## Length of ordinal slice. When x.b < x.a returns zero length. ```nim assert((0..5).len == 6) assert((5..2).len == 0) ```
proc len*(x: HSlice[U, V]): int
## Fast check whether `x` is nil. This is sometimes more efficient than `== nil`.
proc isNil*(x: ref T): bool
## Fast check whether `x` is nil. This is sometimes more efficient than `== nil`.
proc isNil*(x: ptr T): bool
## Fast check whether `x` is nil. This is sometimes more efficient than `== nil`.
proc isNil*(x: cstring): bool
## Provides access to the compiler's instantiation stack line information of a template. Set `fullPaths` to `true` to get an absolute filename.
proc instantiationInfo*(index = -1, fullPaths = false): tuple[

## Writes and flushes the parameters to the standard output.
proc echo*(x: varargs[typed, `$`])
## Same as `echo <#echo,varargs[typed,]>`_, but as a special semantic rule, `debugEcho` pretends to be free of side effects, so that it can be used for debugging routines marked as `noSideEffect <manual.html#pragmas-nosideeffect-pragma>`_.
proc debugEcho*(x: varargs[typed, `$`])

## Returns the first index of `item` in `a` or -1 if not found. This requires appropriate `items` and `==` operations to work.
proc find*(a: T, item: S): int

## Returns true if `item` is in `a` or false if not found. This is a shortcut for `find(a, item) >= 0`.
proc contains*(a: openArray[T], item: T): bool

## Returns the last item of `s` and decreases `s.len` by one. This treats `s` as a stack and implements the common *pop* operation.
proc pop*(s: var seq[T]): T

## Get type information for `x`.
proc getTypeInfo*(x: T): pointer

## Hints the optimizer that `val` is likely going to be true.
template likely*(val: bool): bool

## Hints the optimizer that `val` is likely going to be false.
template unlikely*(val: bool): bool

## Deletes the item at index `i` by moving all `x[i+1..^1]` items by one position.
proc delete*(x: var seq[T], i: Natural)

## Sets the length of string `s` to `newlen`. New slots will not be initialized.
func setLenUninit*(s: var string, newlen: Natural)

## It can be used to determine if a first class iterator has finished.
proc finished*(x: T): bool

## A shorthand for `echo(errormsg); quit(errorcode)`.
proc quit*(errormsg: string, errorcode = QuitFailure)

## returns number of variadic arguments in `x`
macro varargsLen*(x: varargs[untyped]): int

## Generic `repr` operator for slices that is lifted from the components of `x`. Example: ```Nim $(1 .. 5) == "1 .. 5" ```
proc repr*(x: HSlice[T, U]): string

## Adds a char to string `s` and applies the following escaping:
proc addEscapedChar*(s: var string, c: char)

## Appends `x` to string `s` in place, applying quoting and escaping if `x` is a string or char.
proc addQuoted*(s: var string, x: T)

## Generates a tuple constructor expression listing all the local variables in the current scope.
proc locals*(): RootObj

## Special magic to prohibit dynamic binding for `method`:idx: calls. This is similar to `super`:idx: in ordinary OO languages. ```nim # 'someMethod' will be resolved fully statically: procCall someMethod(a, b) ```
proc procCall*(x: untyped)

## Useful when creating a closure in a loop to capture local loop variables by their current iteration values.
template closureScope*(body: untyped): untyped

## Executes a block of code only once (the first time the block is reached). ```nim proc draw(t: Triangle) = once: graphicsInit() line(t.p1, t.p2)
template once*(body: untyped): untyped

## Returns a new string, copying contents of `a`.
proc substr*(a: openArray[char]): string

## Returns a new string containing a substring (slice) of `s`, copying characters from index `first` to index `last` inclusive.
proc substr*(s: string; first, last: int): string

## Convenience `substr <#substr,string,int,int>`_ overload that returns a substring from `first` to the end of the string.
proc substr*(s: string, first = 0): string
## Returns a non-owning slice (a `view`:idx:) of `x` from the element at index `first` to `last` inclusive. Allows passing slices without copying, as opposed to using the slice operator `\`[]\` <#[],openArray[T],HSlice[U: Ordinal,V: Ordinal]>`_. `a.toOpenArray(2, 5).substr() == "cdef"`.
proc toOpenArray*(x: seq[T]; first, last: int): openArray[T]
## Returns a non-owning slice (a `view`:idx:) of `x` from the element at index `first` to `last` inclusive. Allows passing slices without copying, as opposed to using the slice operator `\`[]\` <#[],openArray[T],HSlice[U: Ordinal,V: Ordinal]>`_. `a.toOpenArray(2, 5).substr() == "cdef"`.
proc toOpenArray*(x: openArray[T]; first, last: int): openArray[T]
## Returns a non-owning slice (a `view`:idx:) of `x` from the element at index `first` to `last` inclusive. Allows passing slices without copying, as opposed to using the slice operator `\`[]\` <#[],openArray[T],HSlice[U: Ordinal,V: Ordinal]>`_. `a.toOpenArray(2, 5).substr() == "cdef"`.
proc toOpenArray*(x: array[I, T]; first, last: I): openArray[T]
## Returns a non-owning slice (a `view`:idx:) of `x` from the element at index `first` to `last` inclusive. Allows passing slices without copying, as opposed to using the slice operator `\`[]\` <#[],openArray[T],HSlice[U: Ordinal,V: Ordinal]>`_. `a.toOpenArray(2, 5).substr() == "cdef"`.
proc toOpenArray*(x: string; first, last: int): openArray[char]
## View the selected interval as an open array. Both the first and last indices are inclusive.
proc toOpenArrayByte*(x: string; first, last: int): openArray[byte]
## View the selected interval as an open array. Both the first and last indices are inclusive.
proc toOpenArrayByte*(x: openArray[char]; first, last: int): openArray[byte]
## View the selected interval as an open array. Both the first and last indices are inclusive.
proc toOpenArrayByte*(x: seq[char]; first, last: int): openArray[byte]
## View the selected interval as an open array. Both the first and last indices are inclusive.
proc toOpenArrayChar*(x: openArray[byte]; first, last: int): openArray[char]

## Creates a new array filled with `y`.
proc arrayWith*(y: T, size: static int): array[size, T]

## Creates a new array filled with `default(T)`.
proc arrayWithDefault*(size: static int): array[size, T]
