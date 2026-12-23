import std/asynchttpserver

## This module implements a high performance asynchronous HTTP server.
module asynchttpserver

  ## Returns the port `self` was bound to.
  proc getPort*(self: AsyncHttpServer): Port

  ## Sends the specified headers to the requesting client.
  proc sendHeaders*(req: Request, headers: HttpHeaders): Future[void]

  ## Listen to the given port and address.
  proc listen*(server: AsyncHttpServer; port: Port; address = ""; domain = AF_INET)

  ## Terminates the async http server instance.
  proc close*(server: AsyncHttpServer)
