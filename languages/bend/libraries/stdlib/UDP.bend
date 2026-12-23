# Returns `IO(Result<&1, &1, U32 & String, Socket>)`. Call as `UDP.bind(host, port)`.
def UDP.bind(host: String, port: U32) -> IO(Result<&1, &1, U32 & String, Socket>):

# A datagram goes whole or not at all: a failed send hands it back.
def UDP.send_to(sock: Socket, host: String, port: U32, data: String) -> IO(Socket & Result<&1, &1, (U32 & String) & String, Unit>):

# Returns `IO(Socket & Poll<&1, &1, Result<&1, &1, (U32 & String) & String, Unit>, String>)`. Call as `UDP.try_send_to(sock, host, port, data, ms)`.
def UDP.try_send_to(sock: Socket, host: String, port: U32, data: String, ms: U32) -> IO(Socket & Poll<&1, &1, Result<&1, &1, (U32 & String) & String, Unit>, String>):

# The datagram's bytes as they are (0..255), one List cell each: no UTF-8
# encoding, so a binary protocol's datagram goes out as written. A value
# past 255 fails with EINVAL before anything is sent.
def UDP.send_bytes_to(sock: Socket, host: String, port: U32, data: List<&2, U32>) -> IO(Socket & Result<&1, &1, (U32 & String) & List<&2, U32>, Unit>):

# Returns `IO(Socket & Poll<&1, &1, Result<&1, &1, (U32 & String) & List<&2, U32>, Unit>, List<&2, U32>>)`. Call as `UDP.try_send_bytes_to(sock, host, port, data, ms)`.
def UDP.try_send_bytes_to(sock: Socket, host: String, port: U32, data: List<&2, U32>, ms: U32) -> IO(Socket & Poll<&1, &1, Result<&1, &1, (U32 & String) & List<&2, U32>, Unit>, List<&2, U32>>):

# A datagram may be empty: UDP has no end, so no None{}.
def UDP.recv_from(sock: Socket, max: U32) -> IO(Socket & Result<&1, &1, U32 & String, String & U32 & String>):

# Returns `IO(Socket & Poll<&1, &1, Result<&1, &1, U32 & String, String & U32 & String>, Unit>)`. Call as `UDP.try_recv_from(sock, max, ms)`.
def UDP.try_recv_from(sock: Socket, max: U32, ms: U32) -> IO(Socket & Poll<&1, &1, Result<&1, &1, U32 & String, String & U32 & String>, Unit>):

# The datagram's bytes as they are: no UTF-8 decoding, so every byte of a
# binary datagram survives.
def UDP.recv_bytes_from(sock: Socket, max: U32) -> IO(Socket & Result<&1, &1, U32 & String, String & U32 & List<&2, U32>>):

# Returns `IO(Socket & Poll<&1, &1, Result<&1, &1, U32 & String, String & U32 & List<&2, U32>>, Unit>)`. Call as `UDP.try_recv_bytes_from(sock, max, ms)`.
def UDP.try_recv_bytes_from(sock: Socket, max: U32, ms: U32) -> IO(Socket & Poll<&1, &1, Result<&1, &1, U32 & String, String & U32 & List<&2, U32>>, Unit>):
