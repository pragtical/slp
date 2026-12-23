// Package cookiejar implements an in-memory [RFC 6265]-compliant [http.CookieJar].
package cookiejar // import "net/http/cookiejar"

// PublicSuffixList provides the public suffix of a domain. For example: - the public suffix of "example.com" is "com", - the public suffix of "foo1.foo2.foo3.co.uk" is "co.uk", and - the public suffix of "bar.pvt.k12.ma.us" is "pvt.k12.ma.us".
type PublicSuffixList struct{}

  // PublicSuffix returns the public suffix of domain.
  func (v PublicSuffixList) PublicSuffix(domain string) string

  // String returns a description of the source of this public suffix list. The description will typically contain something like a time stamp or version number.
  func (v PublicSuffixList) String() string

// Options are the options for creating a new [Jar].
type Options struct{}

  // PublicSuffixList is the public suffix list that determines whether an HTTP server can set a cookie for a domain.
  PublicSuffixList PublicSuffixList

// Jar implements the [net/http.CookieJar] interface.
type Jar struct{}

  // Cookies implements the Cookies method of the [http.CookieJar] interface.
  func (v Jar) Cookies(u *url.URL) (cookies []*http.Cookie)

  // SetCookies implements the SetCookies method of the [http.CookieJar] interface.
  func (v Jar) SetCookies(u *url.URL, cookies []*http.Cookie)

// New returns a new cookie jar. A nil [*Options] is equivalent to a zero Options.
func New(o *Options) (*Jar, error)
