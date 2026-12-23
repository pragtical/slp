// Package http provides tasks related to the HTTP protocol.
//
// These are the supported tasks:
// Import with `import "tool/http"`.
package http

// Use `http.Get` with the constraint `Do & {method: "GET"}`.
Get:    Do & {method: "GET"}

// Use `http.Post` with the constraint `Do & {method: "POST"}`.
Post:   Do & {method: "POST"}

// Use `http.Put` with the constraint `Do & {method: "PUT"}`.
Put:    Do & {method: "PUT"}

// Use `http.Delete` with the constraint `Do & {method: "DELETE"}`.
Delete: Do & {method: "DELETE"}

// Use `http.Do`.
Do: {

  // Use `Do._id` with the constraint `"tool/http.Do"`.
  _id: "tool/http.Do"

  // Use `Do.method` with the constraint `string`.
  method: string

  // Use `Do.url` with the constraint `string // TODO: make url.URL type`.
  url:    string // TODO: make url.URL type

  // followRedirects controls whether the http client follows redirects
  // or not. Defaults to true, like the default net/http client in Go.
  followRedirects: *true | bool

  // timeout limits the total time spent on the request, including
  // connection setup, redirects, and reading the response body.
  // It is a positive duration string as accepted by time.Duration,
  // such as "300ms" or "1m30s".
  // If not set, only the surrounding command bounds the request.
  timeout?: string

  // Use `Do.tls`.
  tls: {

  // Use `Do.request`.
  request: {

  // Use `Do.response`.
  response: {

}

// Serve launches a task that listens on the given port and serves HTTP
// requests. (EXPERIMENTAL)
//
// Serve support HTTP multiplexing. Multiple tasks can be configured to be
// served from the same address. Serve will multiplex these different instances
// based on the serving path and, optionally, method.
//
// For more details see the documentation of the routing parameters such as
// path and method.
Serve: {

  // Use `Serve._id` with the constraint `"tool/http.Serve"`.
  _id: "tool/http.Serve"

  // routing configures the HTTP routes that are served.
  //
  // Routing is done based on path and methods (TODO: allow host as well)
  //
  // Literal (that is, non-wildcard) parts of a pattern match the
  // corresponding parts of a request case-sensitively.
  //
  // If no method is given it matches every method. If routing.method is set to
  // "GET", it matches both GET and HEAD requests. Otherwise, the method must
  // match exactly.
  //
  // TODO: When no host is given, every host is matched. A pattern with a host
  // matches URLs on that host only.
  //
  // A path can include wildcard segments of the form {NAME} or {NAME...}. For
  // example, "/b/{bucket}/o/{objectname...}". The wildcard name must be a
  // valid Go identifier. Wildcards must be full path segments: they must be
  // preceded by a slash and followed by either a slash or the end of the
  // string. For example, "/b_{bucket}" is not a valid pattern.
  //
  // Normally a wildcard matches only a single path segment, ending at the
  // next literal slash (not %2F) in the request URL. But if "..." is
  // present, then the wildcard matches the remainder of the URL path,
  // including slashes. (Therefore it is invalid for a "..." wildcard to
  // appear anywhere but at the end of a pattern.) The match for a wildcard
  // can be obtained from request.pathValues with the wildcard's name. A
  // trailing slash in a path acts as an anonymous "..." wildcard.
  //
  // The special wildcard {$} matches only the end of the URL. For example,
  // the pattern "/{$}" matches only the path "/", whereas the pattern "/"
  // matches every path.
  //
  // For matching, both pattern paths and incoming request paths are unescaped
  // segment by segment. So, for example, the path "/a%2Fb/100%25" is treated
  // as having two segments, "a/b" and "100%". The pattern "/a%2fb/" matches
  // it, but the pattern "/a/b/" does not.
  //
  //
  // Precedence
  //
  // If two or more patterns match a request, then the most specific pattern
  // takes precedence. A pattern P1 is more specific than P2 if P1 matches a
  // strict subset of P2’s requests; that is, if P2 matches all the requests
  // of P1 and more. If neither is more specific, then the patterns conflict.
  // There is one exception to this rule: if two patterns would otherwise
  // conflict and one has a host while the other does not, then the pattern
  // with the host takes precedence. If a pattern conflicts with another
  // pattern that is already registered the task will panic.
  //
  // As an example of the general rule, "/images/thumbnails/" is more specific
  // than "/images/", so both can be registered. The former matches paths
  // beginning with "/images/thumbnails/" and the latter will match any other
  // path in the "/images/" subtree.
  //
  // As another example, consider a route with path "/" and method "GET" versus
  // a route with path "/index.html" and no method: both match a GET request
  // for "/index.html", but the former matches all other GET and HEAD requests,
  // while the latter matches any request for "/index.html" that uses a
  // different method. These routes would conflict.
  routing: {

  // request holds data about the incoming HTTP request.
  //
  // Fields marked [runtime] are populated automatically when a request is
  // received. Users can add constraints to these fields to validate input,
  // for example: `form: u!: [string]` to require a query parameter "u".
  //
  // The value field is for user-defined parsing of the request body.
  request: {

  // response defines the HTTP response to send back to the client. All fields
  // are optional and user-defined.
  //
  // Note: sub-tasks (e.g., exec.Run) cannot be nested within response fields.
  // However, sibling tasks defined outside the Serve block can reference
  // request data and their output can be used in the response.
  response: {

}
