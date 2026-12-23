// Package cgi implements CGI (Common Gateway Interface) as specified in RFC 3875.
package cgi // import "net/http/cgi"

// Request returns the HTTP request as represented in the current environment. This assumes the current program is being run by a web server in a CGI environment. The returned Request's Body is populated, if applicable.
func Request() (*http.Request, error)

// RequestFromMap creates an [http.Request] from CGI variables. The returned Request's Body field is not populated.
func RequestFromMap(params map[string]string) (*http.Request, error)

// Serve executes the provided [Handler] on the currently active CGI request, if any. If there's no current CGI environment an error is returned. The provided handler may be nil to use [http.DefaultServeMux].
func Serve(handler http.Handler) error

// Handler runs an executable in a subprocess with a CGI environment.
type Handler struct{}

  // path to the CGI executable
  Path string

  // root URI prefix of handler or empty for "/"
  Root string

  // Dir specifies the CGI executable's working directory. If Dir is empty, the base directory of Path is used. If Path has no base directory, the current working directory is used.
  Dir string

  // extra environment variables to set, if any, as "key=value"
  Env []string

  // environment variables to inherit from host, as "key"
  InheritEnv []string

  // optional log for errors or nil to use log.Print
  Logger *log.Logger

  // optional arguments to pass to child process
  Args []string

  // optional stderr for the child process; nil means os.Stderr
  Stderr io.Writer

  // PathLocationHandler specifies the root http Handler that should handle internal redirects when the CGI process returns a Location header value starting with a "/", as specified in RFC 3875 § 6.3.2. This will likely be http.DefaultServeMux.
  PathLocationHandler http.Handler

  // Serve HTTP for `Handler`. See [the package reference](https://pkg.go.dev/net/http/cgi#Handler.ServeHTTP).
  func (v Handler) ServeHTTP(rw http.ResponseWriter, req *http.Request)
