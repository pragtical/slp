import std/ssl_certs

## Scan for SSL/TLS CA certificates on disk The default locations can be overridden using the SSL_CERT_FILE and SSL_CERT_DIR environment variables.
module ssl_certs

  ## Scan for SSL/TLS CA certificates on disk.
  iterator scanSSLCertificates*(useEnvVars = false): string
