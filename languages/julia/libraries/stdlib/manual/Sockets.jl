using Sockets

"""
Implemented by cluster managers using custom transports. It should establish a logical connection to worker with id pid, specified by config and return a pair of IO objects. Messages from pid to current process will be read off instrm, while messages to be sent to pid will be written to outstrm. The custom transport implementation must ensure that messages are delivered and received completely and in order. connect(manager::ClusterManager.....) sets up TCP/IP socket connections in-between workers.
"""
connect(manager::ClusterManager, pid::Int, config::WorkerConfig)::(instrm::IO, outstrm::IO)

"""
Connect to the host host on port port.
"""
connect([host], port::Integer)::TCPSocket

"""
Connect to the named pipe / UNIX domain socket at path.
"""
connect(path::AbstractString)::PipeEndpoint

"""
Listen on port on the address specified by addr. By default this listens on localhost only. To listen on all interfaces pass IPv4(0) or IPv6(0) as appropriate. backlog determines how many connections can be pending (not having called accept) before the server will begin to reject them. The default value of backlog is 511.
"""
listen([addr, ]port::Integer; backlog::Integer=BACKLOG_DEFAULT)::TCPServer

"""
Create and listen on a named pipe / UNIX domain socket.
"""
listen(path::AbstractString)::PipeServer

"""
Gets the first IP address of the host of the specified IPAddr type. Uses the operating system's underlying getaddrinfo implementation, which may do a DNS lookup.
"""
getaddrinfo(host::AbstractString, IPAddr)::IPAddr

"""
Get an IP address of the local machine, preferring IPv4 over IPv6. Throws if no addresses are available.
"""
getipaddr()::IPAddr

"""
Get the IP addresses of the local machine.
"""
getipaddrs(addr_type::Type{T}=IPAddr; loopback::Bool=false)::Vector{T}

"""
Tests if an IP address is a link-local address. Link-local addresses are not guaranteed to be unique beyond their network segment, therefore routers do not forward them. Link-local addresses are from the address blocks 169.254.0.0/16 or fe80::/10.
"""
islinklocaladdr(addr::IPAddr)::Any

"""
Gets all of the IP addresses of the host. Uses the operating system's underlying getaddrinfo implementation, which may do a DNS lookup.
"""
getalladdrinfo(host::AbstractString)::Vector{IPAddr}

"""
Performs a reverse-lookup for IP address to return a hostname and service using the operating system's underlying getnameinfo implementation.
"""
getnameinfo(host::IPAddr)::String

"""
Get the IP address and port that the given socket is bound to.
"""
getsockname(sock::Union{TCPServer, TCPSocket})::(IPAddr, UInt16)

"""
Get the IP address and port of the remote endpoint that the given socket is connected to. Valid only for connected TCP sockets.
"""
getpeername(sock::TCPSocket)::(IPAddr, UInt16)

"""
Return an IPv4 object from IP address host formatted as an Integer.
"""
IPv4(host::Integer)::IPv4

"""
Return an IPv6 object from IP address host formatted as an Integer.
"""
IPv6(host::Integer)::IPv6

"""
Open a TCP socket using libuv. If delay is true, libuv delays creation of the socket's file descriptor till the first bind call. TCPSocket has various fields to denote the state of the socket as well as its send/receive buffers.
"""
TCPSocket(; delay=true)::Any

"""
Open a UDP socket using libuv. UDPSocket has various fields to denote the state of the socket.
"""
UDPSocket()::Any

"""
Accepts a connection on the given server and returns a connection to the client. An uninitialized client stream may be provided, in which case it will be used instead of creating a new stream.
"""
accept(server[, client])::Any

"""
Create a TCPServer on any port, using hint as a starting point. Returns a tuple of the actual port that the server was created on and the server itself. The backlog argument defines the maximum length to which the queue of pending connections for sockfd may grow.
"""
listenany([host::IPAddr,] port_hint; backlog::Integer=BACKLOG_DEFAULT)::(UInt16, TCPServer)

"""
Send msg over socket to host:port.
"""
send(socket::UDPSocket, host::IPAddr, port::Integer, msg)::Any

"""
Read a UDP packet from the specified socket, and return the bytes received. This call blocks.
"""
recv(socket::UDPSocket)::Any

"""
Read a UDP packet from the specified socket, returning a tuple of (host_port, data), where host_port will be an InetAddr{IPv4} or InetAddr{IPv6}, as appropriate.
"""
recvfrom(socket::UDPSocket)::(host_port, data)

"""
Set UDP socket options.
"""
setopt(sock::UDPSocket; multicast_loop=nothing, multicast_ttl=nothing, enable_broadcast=nothing, ttl=nothing)::Any

"""
Nagle's algorithm batches multiple small TCP packets into larger ones. This can improve throughput but worsen latency. Nagle's algorithm is enabled by default. This function sets whether Nagle's algorithm is active on a given TCP server or socket. The opposite option is called TCP_NODELAY in other languages.
"""
nagle(socket::Union{TCPServer, TCPSocket}, enable::Bool)::Any

"""
On Linux systems, the TCP_QUICKACK is disabled or enabled on socket.
"""
quickack(socket::Union{TCPServer, TCPSocket}, enable::Bool)::Any
