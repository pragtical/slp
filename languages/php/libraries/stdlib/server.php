<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Request headers, script metadata and server environment. Keys depend on
 * the SAPI. Check `$_SERVER['REQUEST_METHOD'] ?? null` before using it.
 * @var array
 */
$_SERVER = [
    /** When doing HTTP authentication this variable is set to the authentication type. */
    'AUTH_TYPE' => null,
    /** Request body size in bytes, when supplied by the server. */
    'CONTENT_LENGTH' => null,
    /** Request body media type, possibly followed by charset or boundary parameters. */
    'CONTENT_TYPE' => null,
    /** The document root directory under which the current script is executing, as defined in the server's configuration file. */
    'DOCUMENT_ROOT' => null,
    /** What revision of the CGI specification the server is using; e.g. `'CGI/1.1'`. */
    'GATEWAY_INTERFACE' => null,
    /** Set to a non-empty value if the script was queried through the HTTPS protocol. */
    'HTTPS' => null,
    /** Media types the client accepts, possibly with quality weights. */
    'HTTP_ACCEPT' => null,
    /** Content encodings the client accepts. */
    'HTTP_ACCEPT_ENCODING' => null,
    /** Language preferences supplied in Accept-Language. */
    'HTTP_ACCEPT_LANGUAGE' => null,
    /** Authorization header, when forwarded by the web server. Avoid logging credentials. */
    'HTTP_AUTHORIZATION' => null,
    /** Connection options sent with the request, if available. */
    'HTTP_CONNECTION' => null,
    /** Raw Cookie header. Use `$_COOKIE` for parsed values. */
    'HTTP_COOKIE' => null,
    /** Host header supplied by the client, possibly including a port. Validate before using it in links. */
    'HTTP_HOST' => null,
    /** Origin supplied by the client for this request, if present. */
    'HTTP_ORIGIN' => null,
    /** Optional referring URL. Never rely on it for access control. */
    'HTTP_REFERER' => null,
    /** Client-provided User-Agent header. It can be missing or spoofed. */
    'HTTP_USER_AGENT' => null,
    /** Forwarded addresses. Trust only the entries set by a configured trusted proxy. */
    'HTTP_X_FORWARDED_FOR' => null,
    /** Original scheme reported by a proxy. Validate the proxy before trusting it. */
    'HTTP_X_FORWARDED_PROTO' => null,
    /** Optional request marker sometimes set to `XMLHttpRequest`. */
    'HTTP_X_REQUESTED_WITH' => null,
    /** Original version of '`PATH_INFO`' before processed by PHP. */
    'ORIG_PATH_INFO' => null,
    /** Contains any client-provided pathname information trailing the actual script filename but preceding the query string, if available. For instance, if the current script was accessed via the URI http://www.example.com/php/path_info.php/some/stuff?foo=bar, then `$_SERVER['PATH_INFO']` would contain `/some/stuff`. */
    'PATH_INFO' => null,
    /** Filesystem- (not document root-) based path to the current script, after the server has done any virtual-to-real mapping. */
    'PATH_TRANSLATED' => null,
    /** When doing Digest HTTP authentication this variable is set to the 'Authorization' header sent by the client (which you should then use to make the appropriate validation). */
    'PHP_AUTH_DIGEST' => null,
    /** When doing HTTP authentication this variable is set to the password provided by the user. */
    'PHP_AUTH_PW' => null,
    /** When doing HTTP authentication this variable is set to the username provided by the user. */
    'PHP_AUTH_USER' => null,
    /** The path of the currently executing script, relative to the document root, usually followed by the '`PATH_INFO`' if there is one. The exact value depends on the SAPI and the web server configuration. For instance, `$_SERVER['PHP_SELF']` in a script at the address http://example.com/foo/bar.php would be /foo/bar.php, and at the address http://example.com/foo/bar.php/baz it would be /foo/bar.php/baz. */
    'PHP_SELF' => null,
    /** The query string, if any, via which the page was accessed. */
    'QUERY_STRING' => null,
    /** The authenticated user if the request is internally redirected. */
    'REDIRECT_REMOTE_USER' => null,
    /** The IP address from which the user is viewing the current page. */
    'REMOTE_ADDR' => null,
    /** The Host name from which the user is viewing the current page. The reverse dns lookup is based on the `REMOTE_ADDR` of the user. */
    'REMOTE_HOST' => null,
    /** The port being used on the user's machine to communicate with the web server. */
    'REMOTE_PORT' => null,
    /** The authenticated user. */
    'REMOTE_USER' => null,
    /** Which request method was used to access the page; e.g. `'GET'`, `'HEAD'`, `'POST'`, `'PUT'`. */
    'REQUEST_METHOD' => null,
    /** Request scheme provided by some servers, such as `https`. */
    'REQUEST_SCHEME' => null,
    /** The timestamp when PHP started processing the request. */
    'REQUEST_TIME' => null,
    /** The timestamp when PHP started processing the request, with microsecond precision. */
    'REQUEST_TIME_FLOAT' => null,
    /** The URI which was given in order to access this page; for instance, '`/index.html`'. */
    'REQUEST_URI' => null,
    /** The absolute pathname of the currently executing script. If a script is executed with the CLI, as a relative path, such as file.php or ../file.php, `$_SERVER['SCRIPT_FILENAME']` will contain the relative path specified by the user. */
    'SCRIPT_FILENAME' => null,
    /** Contains the current script's path. This is useful for pages which need to point to themselves. The __FILE__ constant contains the full path and filename of the current (i.e. included) file. */
    'SCRIPT_NAME' => null,
    /** The IP address of the server under which the current script is executing. */
    'SERVER_ADDR' => null,
    /** The value given to the SERVER_ADMIN (for Apache) directive in the web server configuration file. If the script is running on a virtual host, this will be the value defined for that virtual host. */
    'SERVER_ADMIN' => null,
    /** The name of the server host under which the current script is executing. If the script is running on a virtual host, this will be the value defined for that virtual host. */
    'SERVER_NAME' => null,
    /** The port on the server machine being used by the web server for communication. For default setups, this will be `'80'`; using SSL, for instance, will change this to whatever your defined secure HTTP port is. */
    'SERVER_PORT' => null,
    /** Name and revision of the information protocol via which the page was requested; e.g. `'HTTP/1.0'`; */
    'SERVER_PROTOCOL' => null,
    /** String containing the server version and virtual host name which are added to server-generated pages, if enabled. */
    'SERVER_SIGNATURE' => null,
    /** Server identification string, given in the headers when responding to requests. */
    'SERVER_SOFTWARE' => null,
    /** Contains the number of command line parameters passed to the script (if run on the command line). */
    'argc' => null,
    /** Array of arguments passed to the script. When the script is run on the command line, this gives C-style access to the command line parameters. When called via the GET method, this will contain the query string. */
    'argv' => null,
];
