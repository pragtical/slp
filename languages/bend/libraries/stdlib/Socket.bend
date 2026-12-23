# Runtime primitive provided by the selected Bend backend.
# Result: `Type`.
law Socket:

# Returns `IO(Unit)`. Call as `Socket.close(socket)`.
def Socket.close(socket: Socket) -> IO(Unit):
