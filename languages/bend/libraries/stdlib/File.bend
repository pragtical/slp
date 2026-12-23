# A handle is opaque, a law with no constructor and no field, so no
# program forges one, and linear (Type), so none copies or reuses one.
# Result: `Type`.
law File:

# Open a path with the supplied mode. Handle the error branch before using the file handle.
def File.open(path: String, mode: String) -> IO(Result<&1, &1, U32 & String, File>):

# The path as its bytes (0..255), with no UTF-8 encoding, so a name that
# isn't UTF-8, as IO.args_bytes gives it, opens. A value past 255 fails
# with EINVAL, and a 0 with EILSEQ, as a NUL in File.open's path does.
# Modes are the same as File.open's.
def File.open_bytes(path: List<&2, U32>, mode: String) -> IO(Result<&1, &1, U32 & String, File>):

# Up to max bytes. A short read or a pipe does not stop it before max
# unless the file ends first; EINTR is retried.
def File.read(file: File, max: U32) -> IO(File & Result<&1, &1, U32 & String, String>):

# The next line with its "\n", up to max bytes, so a terminal or a pipe
# answers each line as it comes; "" at the end of the file, or when max
# is 0 (which still fails, as File.read does, on a handle that can't read).
def File.read_line(file: File, max: U32) -> IO(File & Result<&1, &1, U32 & String, String>):

# Returns `IO(File & Result<&1, &1, U32 & String, List<&2, U32>>)`. Call as `File.read_bytes(file, max)`.
def File.read_bytes(file: File, max: U32) -> IO(File & Result<&1, &1, U32 & String, List<&2, U32>>):

# Returns `IO(File & Result<&1, &1, U32 & String, List<&2, U32>>)`. Call as `File.read_at(file, offset, max)`.
def File.read_at(file: File, offset: U32, max: U32) -> IO(File & Result<&1, &1, U32 & String, List<&2, U32>>):

# Returns `IO(File & Result<&1, &1, U32 & String, U32>)`. Call as `File.size(file)`.
def File.size(file: File) -> IO(File & Result<&1, &1, U32 & String, U32>):

# Returns `IO(File & Result<&1, &1, U32 & String, Unit>)`. Call as `File.write(file, data)`.
def File.write(file: File, data: String) -> IO(File & Result<&1, &1, U32 & String, Unit>):

# Returns `IO(File & Result<&1, &1, U32 & String, Unit>)`. Call as `File.write_bytes(file, data)`.
def File.write_bytes(file: File, data: List<&2, U32>) -> IO(File & Result<&1, &1, U32 & String, Unit>):

# Write bytes at offset without moving the position. An append handle or a
# value past 255 fails with EINVAL before any byte is written.
# A Fail may leave a prefix of the bytes written.
def File.write_at(file: File, offset: U32, data: List<&2, U32>) -> IO(File & Result<&1, &1, U32 & String, Unit>):

# Returns `IO(Unit)`. Call as `File.close(file)`.
def File.close(file: File) -> IO(Unit):
