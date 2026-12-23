use crypto::x509;

// Import `crypto::x509` to use these exported functions.
export namespace x509 {

  // Use `x509::strsigalgo(s: asn1::oid)` after importing `crypto::x509`. The result has type `str`.
  export fn strsigalgo(s: asn1::oid) str;

  // Serial number borrowed from 'c'.
  export fn cert_sn(c: *cert) []u8;

  // Writes the DER representation of 'c' to 'dest'.
  export fn cert_derencode(c: *cert, dest: io::handle) (void | io::error);

  // Writes the cert in the PEM format to 'dest'.
  export fn cert_pemencode(c: *cert, dest: io::handle) (void | io::error);

  // Returns the DER encoded size of the cert.
  export fn cert_sz(c: *cert) size;

  // Reads the entire cert from 'src'. If 'buf' is provided the cert is borrowed
  // from it and the caller is responsible to free the resources after use. If
  // 'buf' is not provided, this function will allocate space in order to store
  // the cert. `cert_free` must then be called to free the memory after use.
  //
  // See `CERTBUFSZ` for a buffer size recommendation.
  export fn parse_cert(src: io::handle, buf: []u8 = []) (cert | nomem | error);

  // Reads PEM encoded certificates and stores them into allocated buffers.
  // `certs_free` must be used in order to free the used resources.
  export fn parse_pemcerts(src: io::handle) ([]cert | nomem | error | io::error);

  // Frees allocated buffer of 'c', if created with `parse_cert` or
  // `parse_certbuf`. Has no effect otherwise.
  export fn cert_free(c: *cert) void;

  // Frees the allocated space of 'certs'.
  export fn certs_free(certs: []cert) void;

  // Parses and takes ownership of a cert stored in 'b'. The cert must be DER
  // encoded. `cert_free` must be called to free resources after use, if 'b' is
  // an allocated buffer.
  export fn parse_certbuf(b: []u8) (cert | error);

  // Use `x509::newdniter()` after importing `crypto::x509`. The result has type `dniter`.
  export fn newdniter() dniter;

  // Initialized an iterator for reading the distinguished names of 'rawdn'. Use
  // `dn_next` to iterate over the entries.
  export fn dniter_init(it: *dniter, rawdn: []u8) (void | error);

  // Returns the next distinguished name as a tuple of the raw oid and a value
  // reader as `io::stream`. The value must be read before calling `dn_next`
  // again. The raw oid is borrowed from a static buffer. The reader returns
  // valid UTF-8 multi bytes `utf8reader` or an error on encoding failures.
  export fn dn_next(iter: *dniter) (([]u8, utf8reader) | done | error);

  // Verifies if given signature 'sig' on message 'msg' is valid against the
  // certificate 'c'.
  //
  // This is a low level API and only uses the public key and signature
  // algorithm of 'c', without validating any certificate attributes.
  export fn cert_checksig(c: *cert, algo: asn1::oid, msg: io::handle, sig: []u8, params: sigparams = void) (void | badsig | io::error);

  // Loads the public key of 'c' into 'pub'.
  export fn cert_pubkey(c: *cert, pub: *pubkey) (void | error);

  // A certification chain verifier is an iterator that tries to find valid
  // trust paths from the 'leaf' certificate to trusted certificates provided
  // by 'opts' on each `next_chain` call.
  //
  // 'buf' is required to store the current chain. The maximum chain length
  // depends on its size. You may use `VERIFYBUFSZ` as a generous default.
  export fn verifier(leaf: *cert, opts: *verifyopts, buf: []u8) (chainiter | error);

  // Verifies given cert 'c' by finding a valid chain within given verification
  // options 'opts'.
  //
  // 'buf' is required to cache the the chain during the process. The maximum
  // chain length depends on its size. You may use `VERIFYBUFSZ` as a generous
  // default.
  export fn verify(c: *cert, opts: *verifyopts, buf: []u8) (void | error);

  // Tries to find the next valid chain. On success a path iterator (`pathiter`)
  // is returned, that can be used to loop over the trust path found.
  export fn next_chain(v: *chainiter) (pathiter | error | done);

  // Use `x509::path_next_cert(p: *pathiter)` after importing `crypto::x509`. The result has type `(*cert | done)`.
  export fn path_next_cert(p: *pathiter) (*cert | done);

  // Converts an `error` into an user-friendly string.
  export fn strerror(e: error) str;

  // Returns the keyusage bitmap. See the `keyusage` type for possible bit
  // values. Returns void, if keyusage is not available.
  export fn cert_keyusage(c: *cert) (void | u16);

  // Returns an iterator over the subject alternative names, if available.
  //
  // To iterate over a specific name type, use one of the following functions:
  // `gn_next_dns`, `gn_next_ip`.
  //
  // To iterate over all the name use `gn_trypeek` combined with the previously
  // mentioned functions.
  //
  // for (let gn => gn_trypeek(iter)?) {
  // switch (gn) {
  // case gn::DNS =>
  // let reader = gn_next_dns(iter)? as utf8reader;
  // // ... read all of 'reader'
  // case gn::IP =>
  // let addr = gn_next_ip(iter)? as ip::addr;
  // // ...
  // case =>
  // // skip ones that aren't relevant
  // gn_skip(iter)?;
  // };
  // };
  export fn cert_subjectan(c: *cert) (gniter | void | error);

  // Returns an iterator over the issuer alternative names, if available.
  // See `cert_subjectan` for instructions on how to use it.
  export fn cert_issueran(c: *cert) (gniter | void | error);

  // Returns the authority key identifier. The value is borrowed from 'c'.
  export fn cert_aki(c: *cert) []u8;

  // Returns the subject key identifier. The value is borrowed from 'c'.
  export fn cert_ski(c: *cert) []u8;

  // Closes the iterator. Returns an error, if the iterator is not fully read.
  export fn gn_close(it: *gniter) (void | error);

  // Peeks the type of the next name and returns done, if none available.
  export fn gn_trypeek(it: *gniter) (gn | done | error);

  // Peeks the type of the next name. Returns an error, if not available.
  export fn gn_peek(it: *gniter) (gn | error);

  // Reads current name as DNS from an `gniter`.
  export fn gn_dns(d: *asn1::decoder) (utf8reader | error);

  // Reads current name as URI from an `gniter`.
  export fn gn_uri(d: *asn1::decoder) (utf8reader | error);

  // Reads current name as an RFC822 E-Mail from an `gniter`.
  export fn gn_rfc822(d: *asn1::decoder) (utf8reader | error);

  // Get the next name of type `gn::DNS` (dNSName).
  export fn gn_next_dns(it: *gniter) (utf8reader | done | error);

  // Get the next name of type `gn::IP` (ipAddress).
  export fn gn_next_ip(it: *gniter) (ip::addr | done | error);

  // Skips the next name.
  export fn gn_skip(it: *gniter) (void | done | error);

  // Creates an uninitialized public key.
  export fn newpubkey() pubkey;

  // Verifies a signature with given public key 'p'. Returns the number of bytes
  // read from 'msg' on success.
  export fn pubkey_verify(p: *pubkey, msg: io::handle, algo: asn1::oid, sig: []u8, params: sigparams = void) (size | badsig | io::error);

  // Creates an uninitialized private key. Use `privkey_finish` to wipe private
  // key data after use.
  export fn newprivkey() privkey;

  // Wipes private key data from memory.
  export fn privkey_finish(p: *privkey) void;

  // Use `x509::privkey_sign(p: *privkey, dest: io::handle, a: asn1::oid, msg: []u8, params: sigparams = void)` after importing `crypto::x509`. The result has type `(size | invalid | unsupported | io::error)`.
  export fn privkey_sign(p: *privkey, dest: io::handle, a: asn1::oid, msg: []u8, params: sigparams = void) (size | invalid | unsupported | io::error);

  // Loads a PEM encoded private key from 'src' into 'priv'.
  export fn privkey_load_pem(priv: *privkey, src: io::handle) (void | io::error | invalid | unsupported);

  // Use `x509::_privkey_load_pem(priv: *privkey, src: io::handle)` after importing `crypto::x509`. The result has type `(void | io::error | asn1::error | invalid | unsupported)`.
  export fn _privkey_load_pem(priv: *privkey, src: io::handle) (void | io::error | asn1::error | invalid | unsupported);

  // Adds a certificate to the store. The store will take ownership of the
  // certificate and will invoke `cert_free` when the store is finished.
  export fn store_add(s: *store, c: cert) (void | nomem | io::error);

  // Creates a new variable sized store that allows certificates to be added.
  //
  // Must be finished with `store_finish`.
  export fn newstore() slicestore;

  // Use `x509::newslicestore(certs: []cert)` after importing `crypto::x509`. The result has type `slicestore`.
  export fn newslicestore(certs: []cert) slicestore;

  // Loads all certificates present at given path into 'store'. If it's a
  // directory, only files of this directory will be added. Sub directories will
  // be ignored.
  export fn store_add_path(s: *store, path: str) (void | nomem | fs::error | error);

  // Adds a PEM encoded file stored at 'path'.
  export fn store_add_file(s: *store, path: str) (void | nomem | fs::error | error);

  // Adds a PEM encoded file copied from 'src'.
  export fn store_addfrom_handle(s: *store, src: io::handle) (void | nomem | io::error | error);

  // Releases resources used by the `store` 's'.
  export fn store_finish(s: *store) void;

  // Returns the systems trusted certificates. This call will lazy load them once
  // on the first call and returns the same store on each consequential call.
  export fn sysstore() (slicestore | nomem);

  // String representation of a key usage.
  export fn strkeyusage(ku: keyusage) str;

  // String representation of an external key usage.
  export fn strextkeyusage(eku: extkeyusage) str;

  // String representation of given general name 'gn'.
  export fn strgn(gn: u32) str;

  // Verifies if given the certificate 'c' matches 'host'. Does not verify
  // the certificate itself. See `verify` or `verifier` for how to find
  // a trust path for 'c'.
  //
  // If the name is a `dnsname`, it must be provided as A-label according to
  // RFC 6125. Wildcards are allowed but only on the leftmost part.
  export fn cert_verify_hostname(c: *cert, host: name) (void | error);

}
