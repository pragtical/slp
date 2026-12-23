import std/socketstreams

## This module provides an implementation of the streams interface for sockets. It contains two separate implementations, a `ReadSocketStream <#ReadSocketStream>`_ and a `WriteSocketStream <#WriteSocketStream>`_.
module socketstreams
  ## Adapt an existing socket for the stream reading API. Incoming data is buffered as the stream consumes it.
  proc newReadSocketStream*(s: Socket): owned ReadSocketStream
  ## Reset the socket stream’s internal buffer for reuse with another message.
  proc resetStream*(s: ReadSocketStream)
  ## Adapt an existing socket for stream output. Flush pending data before shutting down the connection.
  proc newWriteSocketStream*(s: Socket): owned WriteSocketStream
  ## Reset the socket stream’s internal buffer for reuse with another message.
  proc resetStream*(s: WriteSocketStream)
