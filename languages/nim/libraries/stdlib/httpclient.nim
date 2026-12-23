import std/httpclient

## This module implements a simple HTTP client that can be used to retrieve webpages and other data.
module httpclient
  ## Retrieves the specified response's `HttpCode`.
  proc code*(response: Response | AsyncResponse): HttpCode

  ## Retrieves the specified response's content type.
  proc contentType*(response: Response | AsyncResponse): string

  ## Retrieves the specified response's content length.
  proc contentLength*(response: Response | AsyncResponse): int

  ## Retrieves the specified response's last modified time.
  proc lastModified*(response: Response | AsyncResponse): DateTime

  ## Retrieves the specified response's body.
  proc body*(response: Response): string

  ## Reads the response's body and caches it. The read is performed only once.
  proc body*(response: AsyncResponse): Future[string]

  ## Constructs a new `TProxy` object.
  proc newProxy*(url: Uri): Proxy

  ## Constructs a new `TProxy` object.
  proc newProxy*(url: string): Proxy
  ## Constructs a new `TProxy` object.
  proc newProxy*(url: Uri; auth: string): Proxy
  ## Constructs a new `TProxy` object.
  proc newProxy*(url: string; auth: string): Proxy
  ## Build the proxy authentication value from the configured credentials.
  proc auth*(p: Proxy): string
  ## Add a value to the multipart data.
  proc add*(p: MultipartData, xs: MultipartEntries): MultipartData

  ## Create a new multipart data object and fill it with the entries `xs` directly.
  proc newMultipartData*(xs: MultipartEntries): MultipartData

  ## Closes any connections held by the HTTP client.
  proc close*(client: HttpClient | AsyncHttpClient)

  ## Get network socket, useful if you want to find out more details about the connection.
  proc getSocket*(client: HttpClient): Socket
  ## Get network socket, useful if you want to find out more details about the connection.
  proc getSocket*(client: AsyncHttpClient): AsyncSocket

  ## Downloads `url` and saves it to `filename`.
  proc downloadFile*(client: HttpClient, url: Uri | string, filename: string)
