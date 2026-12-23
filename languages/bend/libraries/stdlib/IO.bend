# Pattern match on `Emit{value: R}`, `Halt{code: U32, message: String}`, `Exit{code: U32}`.
type IO.OP<-R: Type> is Type:

# Returns `Type`. Call as `IO(A)`.
def IO(-A: Type) -> Type:

# Lift an ordinary value into an IO action without performing any external work.
def IO.pure(-A: Type, x: A) -> IO(A):

# Sequence two effects. The continuation receives the first computation's result and returns the next IO action.
def IO.bind(-A: Type, -B: Type, m: IO(A), f: A -> IO(B)) -> IO(B):

# Returns `IO(Unit)`. Call as `IO.print(text)`.
def IO.print(text: String) -> IO(Unit):

# Returns `IO(Unit)`. Call as `IO.write(text)`.
def IO.write(text: String) -> IO(Unit):

# Returns `IO(Unit)`. Call as `IO.print_err(text)`.
def IO.print_err(text: String) -> IO(Unit):

# Returns `IO(Result<&1, &1, U32 & String, String>)`. Call as `IO.get_env(name)`.
def IO.get_env(name: String) -> IO(Result<&1, &1, U32 & String, String>):

# The computer's time zone by its name in the tz database ("America/Sao_Paulo"):
# TZ when it is set (a name, or the path of a zone's file), the system's own
# otherwise, spelled as the system's zone folder spells it. Fail (ENOENT)
# when there is no name to give: TZ is empty, holds a rule ("<-03>3", "UTC0")
# or a zone the system does not hold, or the system does not say. In a
# browser, the name is the one Intl gives.
def IO.zone() -> IO(Result<&1, &1, U32 & String, String>):

# The command line, less the runtime's own options: the program as invoked
# (the binary, the JS file or the .bend file), then its arguments.
def IO.args() -> IO(List<String>):

# IO.args as the OS hands it over: each entry's bytes (0..255), one List
# cell each, with no UTF-8 decoding, so an argument that isn't UTF-8 (a
# Latin-1 file name) keeps every byte, and File.open_bytes opens it. The
# JS lanes get the arguments already decoded by the host: there, a byte
# that isn't UTF-8 arrives as U+FFFD's UTF-8, EF BF BD.
def IO.args_bytes() -> IO(List<List<&2, U32>>):

# Returns `IO(A)`. Call as `IO.die(A, code, msg)`.
def IO.die(-A: Type, code: U32, msg: String) -> IO(A):

# Returns `IO(Unit)`. Call as `IO.exit(code)`.
def IO.exit(code: U32) -> IO(Unit):

# Returns `IO(A)`. Call as `IO.pass(A, r)`.
def IO.pass(-A: Type, r: Result<&1, &1, U32 & String, A>) -> IO(A):

# Returns `IO(A)`. Call as `IO.try(A, act)`.
def IO.try(-A: Type, act: IO(Result<&1, &1, U32 & String, A>)) -> IO(A):

# Returns `IO(Result<&1, &1, U32 & String, U32>)`. Call as `IO.random_u32()`.
def IO.random_u32() -> IO(Result<&1, &1, U32 & String, U32>):

# Returns `IO(Unit)`. Call as `IO.spawn(A, act)`.
def IO.spawn(-A: Type, act: IO(A)) -> IO(Unit):

# Returns `IO(Unit)`. Call as `IO.sleep(ms)`.
def IO.sleep(ms: U32) -> IO(Unit):

# Returns `IO(Nat)`. Call as `IO.now()`.
def IO.now() -> IO(Nat):

# Returns `IO(U32)`. Call as `IO.thread_count()`.
def IO.thread_count() -> IO(U32):

# Returns `IO(Chan(A))`. Call as `IO.fork.go(A, act, chan)`.
def IO.fork.go(-A: Type, act: IO(A), chan: Chan(A)) -> IO(Chan(A)):

# Returns `IO(Chan(A))`. Call as `IO.fork(A, act)`.
def IO.fork(-A: Type, act: IO(A)) -> IO(Chan(A)):

# Returns `IO(A)`. Call as `IO.join.go(A, chan, got)`.
def IO.join.go(-A: Type, chan: Chan(A), got: Maybe<&1, A>) -> IO(A):

# Returns `IO(A)`. Call as `IO.join(A, chan)`.
def IO.join(-A: Type, +chan: Chan(A)) -> IO(A):

# Returns `IO(Unit)`. Call as `IO.within.deadline(A, result, got)`.
def IO.within.deadline(-A: Type, result: Chan(Maybe<&1, A>), got: Poll<&1, &1, Maybe<&1, Unit>, Unit>) -> IO(Unit):

# Returns `IO(Maybe<&1, A>)`. Call as `IO.within.go(A, ms, won, zero)`.
def IO.within.go(-A: Type, ms: U32, won: IO(Maybe<&1, A>), zero: Bool) -> IO(Maybe<&1, A>):

# Some{x} if act answers x within ms milliseconds, else None{}. After a
# timeout, the action still runs to its end before the program exits.
def IO.within(-A: Type, ms: U32, act: IO(A)) -> IO(Maybe<&1, A>):
