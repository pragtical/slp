import std/cgi

## This module implements helper procs for CGI applications. Example:
module cgi

  ## Encodes a value to be XML safe: * `"` is replaced by `&quot;` * `<` is replaced by `&lt;` * `>` is replaced by `&gt;` * `&` is replaced by `&amp;` * every other character is carried over.
  proc xmlEncode*(s: string): string

  ## Raises a `CgiError` exception with message `msg`.
  proc cgiError*(msg: string)

  ## Reads and decodes CGI data and yields the (name, value) pairs the data consists of.
  iterator decodeData*(data: string): tuple[key, value: string]

  ## Reads CGI data from a string.
  proc readData*(data: string): StringTableRef

  ## Validates data; raises `CgiError` if this fails. This checks that each variable name of the CGI `data` occurs in the `validKeys` array.
  proc validateData*(data: StringTableRef, validKeys: varargs[string])

  ## Returns contents of the `CONTENT_LENGTH` environment variable.
  proc getContentLength*(): string

  ## Returns contents of the `CONTENT_TYPE` environment variable.
  proc getContentType*(): string

  ## Returns contents of the `DOCUMENT_ROOT` environment variable.
  proc getDocumentRoot*(): string

  ## Returns contents of the `GATEWAY_INTERFACE` environment variable.
  proc getGatewayInterface*(): string

  ## Returns contents of the `HTTP_ACCEPT` environment variable.
  proc getHttpAccept*(): string

  ## Returns contents of the `HTTP_ACCEPT_CHARSET` environment variable.
  proc getHttpAcceptCharset*(): string

  ## Returns contents of the `HTTP_ACCEPT_ENCODING` environment variable.
  proc getHttpAcceptEncoding*(): string

  ## Returns contents of the `HTTP_ACCEPT_LANGUAGE` environment variable.
  proc getHttpAcceptLanguage*(): string

  ## Returns contents of the `HTTP_CONNECTION` environment variable.
  proc getHttpConnection*(): string

  ## Returns contents of the `HTTP_COOKIE` environment variable.
  proc getHttpCookie*(): string

  ## Returns contents of the `HTTP_HOST` environment variable.
  proc getHttpHost*(): string

  ## Returns contents of the `HTTP_REFERER` environment variable.
  proc getHttpReferer*(): string

  ## Returns contents of the `HTTP_USER_AGENT` environment variable.
  proc getHttpUserAgent*(): string

  ## Returns contents of the `PATH_INFO` environment variable.
  proc getPathInfo*(): string

  ## Returns contents of the `PATH_TRANSLATED` environment variable.
  proc getPathTranslated*(): string

  ## Returns contents of the `QUERY_STRING` environment variable.
  proc getQueryString*(): string

  ## Returns contents of the `REMOTE_ADDR` environment variable.
  proc getRemoteAddr*(): string

  ## Returns contents of the `REMOTE_HOST` environment variable.
  proc getRemoteHost*(): string

  ## Returns contents of the `REMOTE_IDENT` environment variable.
  proc getRemoteIdent*(): string

  ## Returns contents of the `REMOTE_PORT` environment variable.
  proc getRemotePort*(): string

  ## Returns contents of the `REMOTE_USER` environment variable.
  proc getRemoteUser*(): string

  ## Returns contents of the `REQUEST_METHOD` environment variable.
  proc getRequestMethod*(): string

  ## Returns contents of the `REQUEST_URI` environment variable.
  proc getRequestURI*(): string

  ## Returns contents of the `SCRIPT_FILENAME` environment variable.
  proc getScriptFilename*(): string

  ## Returns contents of the `SCRIPT_NAME` environment variable.
  proc getScriptName*(): string

  ## Returns contents of the `SERVER_ADDR` environment variable.
  proc getServerAddr*(): string

  ## Returns contents of the `SERVER_ADMIN` environment variable.
  proc getServerAdmin*(): string

  ## Returns contents of the `SERVER_NAME` environment variable.
  proc getServerName*(): string

  ## Returns contents of the `SERVER_PORT` environment variable.
  proc getServerPort*(): string

  ## Returns contents of the `SERVER_PROTOCOL` environment variable.
  proc getServerProtocol*(): string

  ## Returns contents of the `SERVER_SIGNATURE` environment variable.
  proc getServerSignature*(): string

  ## Returns contents of the `SERVER_SOFTWARE` environment variable.
  proc getServerSoftware*(): string

  ## Fills the appropriate environment variables to test your CGI application. This can only simulate the 'GET' request method. `keysvalues` should provide embedded (name, value)-pairs. Example: ```Nim setTestData("name", "Hanz", "password", "12345") ```
  proc setTestData*(keysvalues: varargs[string])

  ## Calls this before starting to send your HTML data to `stdout`. This implements this part of the CGI protocol: ```Nim write(stdout, "Content-type: text/html\n\n") ```
  proc writeContentType*()

  ## Tries to reset browser state and writes `data` to stdout in <plaintext> tag.
  proc writeErrorMessage*(data: string)

  ## Makes Nim output stacktraces to stdout, instead of server log.
  proc setStackTraceStdout*()

  ## Sets a cookie.
  proc setCookie*(name, value: string)

  ## Gets a cookie. If no cookie of `name` exists, "" is returned.
  proc getCookie*(name: string): string

  ## Checks if a cookie of `name` exists.
  proc existsCookie*(name: string): bool
