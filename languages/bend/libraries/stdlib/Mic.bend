# Runtime primitive provided by the selected Bend backend.
# Result: `Type`.
law Mic:

# The default microphone, heard at rate samples a second on one channel (the
# system converts from the device's own). A rate outside 8000 to 192000
# fails with EINVAL, no input device with ENODEV, and on macOS a microphone
# the user has refused this program with EACCES; the first open asks, and
# waits for the answer. The JS lane opens a microphone that hears nothing.
def Mic.open(rate: U32) -> IO(Result<&1, &1, U32 & String, Mic>):

# The samples heard since the last read, oldest first, each from -1.0 to
# 1.0. The microphone keeps 65536 of them; past that, what it hears is
# dropped until a read makes room.
def Mic.read(mic: Mic) -> IO(Mic & List<&2, F32>):

# Returns `IO(Unit)`. Call as `Mic.close(mic)`.
def Mic.close(mic: Mic) -> IO(Unit):
