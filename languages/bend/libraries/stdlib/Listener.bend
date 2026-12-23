# Runtime primitive provided by the selected Bend backend.
# Result: `Type`.
law Listener:

# Returns `IO(Unit)`. Call as `Listener.close(listener)`.
def Listener.close(listener: Listener) -> IO(Unit):
