# A channel is Data: the computations it links each hold a copy.
# Inputs in order: `-A: Type`.
# Result: `Data`.
law Chan:

# Returns `IO(Chan(A))`. Call as `Chan.new(A, room)`.
def Chan.new(-A: Type, room: U32) -> IO(Chan(A)):

# Done{} once the channel takes the value, Fail{value} if it is closed.
def Chan.send(-A: Type, chan: Chan(A), value: A) -> IO(Result<&1, &1, A, Unit>):

# Some{value}, or None{} once the channel is closed and drained.
def Chan.recv(-A: Type, chan: Chan(A)) -> IO(Maybe<&1, A>):

# Returns `IO(Poll<&1, &1, Result<&1, &1, A, Unit>, A>)`. Call as `Chan.try_send(A, chan, value, ms)`.
def Chan.try_send(-A: Type, chan: Chan(A), value: A, ms: U32) -> IO(Poll<&1, &1, Result<&1, &1, A, Unit>, A>):

# Returns `IO(Poll<&1, &1, Maybe<&1, A>, Unit>)`. Call as `Chan.try_recv(A, chan, ms)`.
def Chan.try_recv(-A: Type, chan: Chan(A), ms: U32) -> IO(Poll<&1, &1, Maybe<&1, A>, Unit>):

# Returns `IO(Unit)`. Call as `Chan.close(A, chan)`.
def Chan.close(-A: Type, chan: Chan(A)) -> IO(Unit):
