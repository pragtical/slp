# Runtime primitive provided by the selected Bend backend.
# Result: `Type`.
law Audio:

# Returns `IO(Result<&1, &1, U32 & String, Audio>)`. Call as `Audio.open(rate)`.
def Audio.open(rate: U32) -> IO(Result<&1, &1, U32 & String, Audio>):

# Returns `IO(Audio & U32)`. Call as `Audio.write(audio, samples)`.
def Audio.write(audio: Audio, samples: List<&2, F32>) -> IO(Audio & U32):

# Returns `IO(Unit)`. Call as `Audio.close(audio)`.
def Audio.close(audio: Audio) -> IO(Unit):
