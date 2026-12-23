# Returns `IO(Result<&1, &1, U32 & String, Listener>)`. Call as `TCP.listen(host, port)`.
def TCP.listen(host: String, port: U32) -> IO(Result<&1, &1, U32 & String, Listener>):

# Returns `IO(Listener & Result<&1, &1, U32 & String, Socket>)`. Call as `TCP.accept(listener)`.
def TCP.accept(listener: Listener) -> IO(Listener & Result<&1, &1, U32 & String, Socket>):

# Returns `IO(Listener & Poll<&1, &1, Result<&1, &1, U32 & String, Socket>, Unit>)`. Call as `TCP.try_accept(listener, ms)`.
def TCP.try_accept(listener: Listener, ms: U32) -> IO(Listener & Poll<&1, &1, Result<&1, &1, U32 & String, Socket>, Unit>):

# Returns `IO(Result<&1, &1, U32 & String, Socket>)`. Call as `TCP.connect(host, port)`.
def TCP.connect(host: String, port: U32) -> IO(Result<&1, &1, U32 & String, Socket>):

# A failed or timed-out send returns the exact unsent bytes: the kernel
# may stop inside UTF-8. Resume with TCP.send_bytes. Sent means taken by
# the kernel, not yet read by the peer.
def TCP.send(sock: Socket, data: String) -> IO(Socket & Result<&1, &1, (U32 & String) & List<&2, U32>, Unit>):

# Returns `IO(Socket & Poll<&1, &1, Result<&1, &1, (U32 & String) & List<&2, U32>, Unit>, List<&2, U32>>)`. Call as `TCP.try_send(sock, data, ms)`.
def TCP.try_send(sock: Socket, data: String, ms: U32) -> IO(Socket & Poll<&1, &1, Result<&1, &1, (U32 & String) & List<&2, U32>, Unit>, List<&2, U32>>):

# Some{data}, or None{} once the peer has sent everything (it may still
# read). A max of 0 fails with EINVAL, as in every receive below.
def TCP.recv(sock: Socket, max: U32) -> IO(Socket & Result<&1, &1, U32 & String, Maybe<&1, String>>):

# Returns `IO(Socket & Poll<&1, &1, Result<&1, &1, U32 & String, Maybe<&1, String>>, Unit>)`. Call as `TCP.try_recv(sock, max, ms)`.
def TCP.try_recv(sock: Socket, max: U32, ms: U32) -> IO(Socket & Poll<&1, &1, Result<&1, &1, U32 & String, Maybe<&1, String>>, Unit>):

# The bytes as they are (0..255), one List cell each: no UTF-8 decoding, so
# binary data and a character split between two reads survive. A value past
# 255 fails with EINVAL before any byte is sent.
def TCP.send_bytes(sock: Socket, data: List<&2, U32>) -> IO(Socket & Result<&1, &1, (U32 & String) & List<&2, U32>, Unit>):

# Returns `IO(Socket & Poll<&1, &1, Result<&1, &1, (U32 & String) & List<&2, U32>, Unit>, List<&2, U32>>)`. Call as `TCP.try_send_bytes(sock, data, ms)`.
def TCP.try_send_bytes(sock: Socket, data: List<&2, U32>, ms: U32) -> IO(Socket & Poll<&1, &1, Result<&1, &1, (U32 & String) & List<&2, U32>, Unit>, List<&2, U32>>):

# Returns `IO(Socket & Result<&1, &1, U32 & String, Maybe<&1, List<&2, U32>>>)`. Call as `TCP.recv_bytes(sock, max)`.
def TCP.recv_bytes(sock: Socket, max: U32) -> IO(Socket & Result<&1, &1, U32 & String, Maybe<&1, List<&2, U32>>>):

# Returns `IO(Socket & Poll<&1, &1, Result<&1, &1, U32 & String, Maybe<&1, List<&2, U32>>>, Unit>)`. Call as `TCP.try_recv_bytes(sock, max, ms)`.
def TCP.try_recv_bytes(sock: Socket, max: U32, ms: U32) -> IO(Socket & Poll<&1, &1, Result<&1, &1, U32 & String, Maybe<&1, List<&2, U32>>>, Unit>):
