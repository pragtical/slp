import std.bitmanip;

/// Allows creating `bitfields` inside `structs`, `classes` and `unions`.
string bitfields(T...)();

/// Swaps the endianness of the given integral value or character.
T swapEndian(T)(const T val);

/// Converts the given value from the native endianness to big endian and returns it as a `ubyte[n]` where `n` is the size of the given type.
auto nativeToBigEndian(T)(const T val);

/// Converts the given value from big endian to the native endianness and returns it. The value is given as a `ubyte[n]` where `n` is the size of the target type. You must give the target type as a template argument, because there are multiple types with the same size and so the type of the argument is not enough to determine the return type.
T bigEndianToNative(T, size_t n)(ubyte[n] val);

/// Converts the given value from the native endianness to little endian and returns it as a `ubyte[n]` where `n` is the size of the given type.
auto nativeToLittleEndian(T)(const T val);

/// Converts the given value from little endian to the native endianness and returns it. The value is given as a `ubyte[n]` where `n` is the size of the target type. You must give the target type as a template argument, because there are multiple types with the same size and so the type of the argument is not enough to determine the return type.
T littleEndianToNative(T, size_t n)(ubyte[n] val);

/// Takes a range of `ubyte`s and converts the first `T.sizeof` bytes to `T`. The value returned is converted from the given endianness to the native endianness. The range is not consumed.
T peek(T, Endian endianness = Endian.bigEndian, R)(R range);

/// Takes a range of `ubyte`s and converts the first `T.sizeof` bytes to `T`. The value returned is converted from the given endianness to the native endianness. The range is not consumed.
T peek(T, Endian endianness = Endian.bigEndian, R)(R range, size_t index);

/// Takes a range of `ubyte`s and converts the first `T.sizeof` bytes to `T`. The value returned is converted from the given endianness to the native endianness. The range is not consumed.
T peek(T, Endian endianness = Endian.bigEndian, R)(R range, size_t* index);

/// Takes a range of `ubyte`s and converts the first `T.sizeof` bytes to `T`. The value returned is converted from the given endianness to the native endianness. The `T.sizeof` bytes which are read are consumed from the range.
T read(T, Endian endianness = Endian.bigEndian, R)(ref R range);

/// Takes an integral value, converts it to the given endianness, and writes it to the given range of `ubyte`s as a sequence of `T.sizeof` `ubyte`s starting at index. `hasSlicing!R` must be `true`.
void write(T, Endian endianness = Endian.bigEndian, R)(R range, const T value, size_t index);

/// Takes an integral value, converts it to the given endianness, and writes it to the given range of `ubyte`s as a sequence of `T.sizeof` `ubyte`s starting at index. `hasSlicing!R` must be `true`.
void write(T, Endian endianness = Endian.bigEndian, R)(R range, const T value, size_t* index);

/// Takes an integral value, converts it to the given endianness, and appends it to the given range of `ubyte`s (using `put`) as a sequence of `T.sizeof` `ubyte`s starting at index. `hasSlicing!R` must be `true`.
void append(T, Endian endianness = Endian.bigEndian, R)(R range, const T value);

/// Range that iterates the indices of the set bits in `value`. Index 0 corresponds to the least significant bit. For signed integers, the highest index corresponds to the sign bit.
auto bitsSet(T)(const T value);
