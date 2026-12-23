// convert a time in seconds since 00:00:00 UTC, Thursday, 1 January 1970 into a string, using the same format string syntax as POSIX strftime. If localtime is true, then the time will be displayed using the local timezone, otherwise it will use UTC. Returns an empty string on error.
def format_time(format: string, time: int, localtime: bool) -> string:

// returns three vectors representing all elements in a folder, the first vector containing all names, the second vector containing sizes in bytes (or -1 if a directory), and the third as the number of seconds since 00:00:00 UTC, Thursday, 1 January 1970, not including leap seconds. set rel use a relative path, default is absolute. Returns nil if folder couldn't be scanned.
def scan_folder(folder: string, rel: bool = false) -> [string]?, [int]?, [int]?:

// returns the contents of a file as a string, or nil if the file can't be found. you may use either \ or / as path separators
def read_file(file: string, textmode: int = 0) -> string?:

// creates a file with the contents of a string, returns false if writing wasn't possible
def write_file(file: string, contents: string, textmode: int = 0, absolute_path: int = 0) -> int:

// renames a file, returns false if it wasn't possible
def rename_file(old_file: string, new_file: string) -> int:

// deletes a file, returns false if it wasn't possible. Will search in all import dirs.
def delete_file(file: string) -> int:

// checks whether a file exists.
def exists_file(file: string) -> int:

// launches a sub process, with optionally a stdin for the process, and returns its return code (or -1 if it couldn't launch at all), and any output
def launch_subprocess(commandline: [string], stdin: string = nil) -> int, string:

// converts a vector of ints/floats (or structs of them) to a buffer, where each scalar is written with "width" bytes (1/2/4/8, default 4). Returns nil if the type couldn't be converted. Uses native endianness. Offset and len can specify a slice of the input, but if not specified default to all.
def vector_to_buffer(vec: [any], width: int = 4, offset: int = 0, len: int = 0) -> string:

// ensures a string is at least size characters. if it is, just returns the existing string, otherwise returns it grown to that size (with optionally extra bytes added), with any new characters set to char: grown in place when the string has the room (see string_with_capacity), else as a new string of exactly that size. You can specify a negative size to mean relative to the end, i.e. new characters will be added at the start. Together with the write_ functions this lets a string be used as a byte buffer: those write into the string in place (visible thru every reference to it), except that a string constant is copied first, so a literal never changes.
def ensure_size(string: string, size: int, char: int, extra: int = 0) -> string:

// writes a value as little endian to a string at location i, in place, so the write is visible thru every reference to the string. A write past the end grows the string to end right after the value (bytes skipped over are 0): in place as well when the string has the room (see string_with_capacity), else as a new string with room to grow as much again, which is what a string that had to grow that way gets. Returns the string, which is the new one if it had to move or was a string constant (see ensure_size), and the index of the location right after where the value was written. The _back version writes relative to the end (and writes before the index), and grows the string to twice what it needs, with 0 bytes at the front, so what it wrote keeps its place from the end
def write_int64_le(string: string, i: int, val: int) -> string, int:

// (see write_int64_le)
def write_int32_le(string: string, i: int, val: int) -> string, int:

// (see write_int64_le)
def write_int16_le(string: string, i: int, val: int) -> string, int:

// (see write_int64_le)
def write_int8_le(string: string, i: int, val: int) -> string, int:

// (see write_int64_le)
def write_float64_le(string: string, i: int, val: float) -> string, int:

// (see write_int64_le)
def write_float32_le(string: string, i: int, val: float) -> string, int:

// (see write_int64_le)
def write_int64_le_back(string: string, i: int, val: int) -> string, int:

// (see write_int64_le)
def write_int32_le_back(string: string, i: int, val: int) -> string, int:

// (see write_int64_le)
def write_int16_le_back(string: string, i: int, val: int) -> string, int:

// (see write_int64_le)
def write_int8_le_back(string: string, i: int, val: int) -> string, int:

// (see write_int64_le)
def write_float64_le_back(string: string, i: int, val: float) -> string, int:

// (see write_int64_le)
def write_float32_le_back(string: string, i: int, val: float) -> string, int:

// writes a substring into another string at i (see also write_int64_le)
def write_substring(string: string, i: int, substr: string, nullterm: int) -> string, int:

// Call `write_substring_back(string: string, i: int, substr: string, nullterm: int)` from the file built-ins.
def write_substring_back(string: string, i: int, substr: string, nullterm: int) -> string, int:

// returns if the two substrings are equal (0), or a < b (-1) or a > b (1).
def compare_substring(string_a: string, i_a: int, string_b: string, i_b: int, len: int) -> int:

// reads a value as little endian from a string at location i. The value must be within bounds of the string. Returns the value, and the index of the location right after where the value was read. The _back version reads relative to the end (and reads before the index)
def read_int64_le(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_int32_le(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_int16_le(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_int8_le(string: string, i: int) -> int, int:

// reads a value as little endian from a string at location i. The value must be within bounds of the string. Returns the value, and the index of the location right after where the value was read. The _back version reads relative to the end (and reads before the index)
def read_uint64_le(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_uint32_le(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_uint16_le(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_uint8_le(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_float64_le(string: string, i: int) -> float, int:

// (see read_int64_le)
def read_float32_le(string: string, i: int) -> float, int:

// (see read_int64_le)
def read_int64_le_back(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_int32_le_back(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_int16_le_back(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_int8_le_back(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_uint64_le_back(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_uint32_le_back(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_uint16_le_back(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_uint8_le_back(string: string, i: int) -> int, int:

// (see read_int64_le)
def read_float64_le_back(string: string, i: int) -> float, int:

// (see read_int64_le)
def read_float32_le_back(string: string, i: int) -> float, int:
