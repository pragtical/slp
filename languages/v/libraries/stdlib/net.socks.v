// `net.socks` connects through SOCKS5 proxies, with optional username/password authentication. Destinations may be IPv4 addresses or domain names, followed by a port. IPv6 destinations are currently unsupported, including bracketed and scoped literals. Attempting one returns `IPv6 SOCKS5 destinations are not supported` and closes the connection to the proxy without sending a CONNECT request. Domain names made only of hexadecimal letters are still encoded as domains.
module socks

  // dial initiates a new connection through the SOCKS5 proxy.
  pub fn (s SOCKS5Dialer) dial(address string) !net.Connection

  // new_socks5_dialer creates a dialer that will use a SOCKS5 proxy server to
  // initiate connections. An underlying dialer is required to initiate the
  // connection to the proxy server. Most users should use either
  // net.default_tcp_dialer or ssl.create_ssl_dialer.
  pub fn new_socks5_dialer(base net.Dialer, proxy_address string, username string, password string) net.Dialer

  // socks5_dial create new instance of &net.TcpConn
  pub fn socks5_dial(proxy_url string, host string, username string, password string) !&net.TcpConn

  // socks5_ssl_dial dials `host` through the SOCKS5 proxy and wraps the socket in TLS.
  // Omitting `config` accepts any server certificate; pass the caller's TLS fields to check it.
  pub fn socks5_ssl_dial(proxy_url string, host string, username string, password string, config ssl.SSLConnectConfig) !&ssl.SSLConn

  // SOCKS5Dialer implements the Dialer interface initiating connections through a SOCKS5 proxy.
  pub struct SOCKS5Dialer {
  pub:
    // Dialer of `SOCKS5Dialer`. Used by `dial()`.
    dialer net.Dialer
    // Password of `SOCKS5Dialer`. Used by `dial()`.
    password string
    // Proxy address of `SOCKS5Dialer`. Used by `dial()`.
    proxy_address string
    // Username of `SOCKS5Dialer`. Used by `dial()`.
    username string
  }
