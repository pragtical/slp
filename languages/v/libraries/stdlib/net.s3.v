// `net.s3` is an S3-compatible client written in pure V.
module s3

  // algo is the SigV4 algorithm marker S3 expects.
  pub const algo

  // empty_sha256 is `sha256("")` precomputed. Used for HEAD/GET/DELETE where
  // there is no body and we want a real hash for stricter S3 endpoints.
  pub const empty_sha256

  // 5 GiB
  pub const max_part_size

  // hard S3 limit
  pub const max_parts

  // Multipart upload constants — defaults aligned with the S3 protocol limits.
  // 5 MiB
  pub const min_part_size

  // service_name is the SigV4 service identifier baked into the signing key.
  pub const service_name

  // unsigned_payload is the magic string used in `x-amz-content-sha256` when
  // the payload is not pre-hashed. Used by the single-shot put path to avoid
  // buffering / re-scanning the entire body just to sign it.
  pub const unsigned_payload

  // version is the module version, kept in sync with v.mod.
  pub const version

  // ACL is the canned Access Control List applied to a stored object or bucket.
  // Values match the S3 wire protocol.
  pub enum Acl

  // StorageClass enumerates the standard S3 storage tiers. `.unset` means the
  // server default (typically STANDARD) and produces no `x-amz-storage-class`
  // header. Providers vary on which tiers they actually honour.
  pub enum StorageClass

  // to_header_value renders the ACL as the canonical S3 string used in headers
  // and presigned query parameters. `.unset` returns an empty string so callers
  // can skip the header.
  pub fn (s Acl) to_header_value() string

  // abort_multipart cancels an in-flight upload. Best-effort — callers usually
  // invoke it inside an error path and don't care about the result.
  pub fn (s Client) abort_multipart(key string, upload_id string, opts PutOptions) !

  // bucket_exists checks bucket existence/access. Returns true if accessible (200),
  // false on 404 / 403 (no such bucket or no read permission), error on other
  // statuses. Uses HEAD under the hood — no body is fetched.
  pub fn (s Client) bucket_exists(opts BucketOptions) !bool

  // complete_multipart finalizes a multipart upload. Parts must be in ascending
  // `part_number` order; we sort defensively.
  pub fn (s Client) complete_multipart(key string, upload_id string, parts []PartRef, opts PutOptions) !

  // create_bucket creates a new bucket. Returns:
  //   - nil on success (HTTP 200)
  //   - S3Error("BucketAlreadyOwnedByYou") if you already own this bucket
  //   - S3Error("BucketAlreadyExists") if someone else owns it
  //   - S3Error("InvalidBucketName") for non-conformant names
  //
  // The S3 wire response for these states is HTTP 409, parsed from the
  // returned XML body.
  pub fn (s Client) create_bucket(opts BucketOptions) !

  // delete removes a single object. S3 returns 204 on success, 204 on
  // already-absent (idempotent) — we surface success in both cases.
  pub fn (s Client) delete(key string, opts StatOptions) !

  // delete_bucket removes an empty bucket. S3 returns 409 BucketNotEmpty if it
  // still has keys — caller is expected to clean up first or handle the error.
  pub fn (s Client) delete_bucket(opts BucketOptions) !

  // exists is `stat` + boolean: true on 200, false on 404, error otherwise.
  pub fn (s Client) exists(key string, opts StatOptions) !bool

  // file returns a File reference for the given key, bound to this client.
  // `path` may be `<bucket>/<key>` if the client has no default bucket and
  // `bucket` here is empty.
  pub fn (s Client) file(key string, opts FileOptions) File

  // get downloads the entire object body into memory. For large files set a
  // `range` and assemble the result yourself, or use a presigned URL with an
  // HTTP streaming client.
  pub fn (s Client) get(key string, opts GetOptions) ![]u8

  // get_string is a convenience wrapper around `get` that returns the body as a
  // V `string`.
  pub fn (s Client) get_string(key string, opts GetOptions) !string

  // initiate_multipart starts an upload and returns the UploadId. ACL,
  // content-type, and friends from `opts` are sent here — they apply to the
  // final object.
  pub fn (s Client) initiate_multipart(key string, opts PutOptions) !string

  // list returns up to ~1000 objects matching `opts`. Use the returned
  // `next_continuation_token` to page through more.
  //
  // Speaks the ListObjectsV2 protocol.
  pub fn (s Client) list(opts ListOptions) !ListResult

  // presign generates a presigned URL — see PresignOptions for tunables.
  pub fn (s Client) presign(key string, opts PresignOptions) !string

  // put uploads `data` to `key`. Use `upload_file` / `upload_bytes_multipart`
  // for streaming or for files larger than ~100 MiB; `put` keeps everything in
  // memory.
  pub fn (s Client) put(key string, data []u8, opts PutOptions) !

  // size returns just the Content-Length of the object.
  pub fn (s Client) size(key string, opts StatOptions) !i64

  // start_multipart begins a multipart upload and returns a MultipartUploader.
  // Memory cost: zero — each `upload(chunk)` call streams the chunk to S3 and
  // returns when it is acknowledged.
  pub fn (s Client) start_multipart(key string, opts PutOptions) !MultipartUploader

  // stat returns the object metadata (size / last_modified / etag / content_type).
  // Returns an `S3Error` with code `NoSuchKey` when the object doesn't exist.
  pub fn (s Client) stat(key string, opts StatOptions) !Stat

  // upload_bytes_multipart uploads an in-memory byte buffer using multipart.
  // Useful for large generated payloads (test fixtures up to 5 GiB). Uses up
  // to `Client.queue_size` parallel part uploads.
  pub fn (s Client) upload_bytes_multipart(key string, data []u8, opts PutOptions) !

  // upload_file streams a local file to S3, choosing single-part or multipart
  // based on size. Use this for files larger than ~50 MiB or anything you
  // don't want to slurp into memory.
  //
  // `key` is the destination object key. The local file is read in
  // `client.part_size` chunks (default 5 MiB).
  pub fn (s Client) upload_file(key string, local_path string, opts PutOptions) !

  // upload_file_multipart streams a local file part-by-part with up to
  // `Client.queue_size` concurrent uploads. Peak memory is roughly
  // `queue_size * part_size`.
  pub fn (s Client) upload_file_multipart(key string, local_path string, size i64, opts PutOptions) !

  // upload_part uploads a single chunk and returns the server-side ETag. Up to
  // `Client.retry` attempts with exponential backoff (200ms, 400ms, 800ms, …)
  // on transient failures.
  //
  // The payload is always SHA-256-signed (not `UNSIGNED-PAYLOAD`) so the
  // service validates byte-for-byte integrity end-to-end. Multipart uploads
  // don't carry a Content-MD5 header by default; without payload signing a
  // flipped bit in transit would silently produce a corrupt object that
  // passes the multipart ETag check.
  pub fn (s Client) upload_part(key string, upload_id string, part_number int, data []u8, opts PutOptions) !string

  // extra_path returns the path component of `c.endpoint`, including any
  // leading '/'. Useful for proxies that mount S3 under a sub-path.
  pub fn (s Credentials) extra_path() string

  // host_only returns the bare host[:port] from `c.endpoint`, stripping any
  // scheme and trailing path. Returned value is what gets signed in the
  // `host` header for SigV4.
  pub fn (s Credentials) host_only() string

  // merge produces a copy of `c` with non-empty fields from `other` overriding.
  // Useful when callers pass per-call overrides while keeping a default Client.
  pub fn (s Credentials) merge(other Credentials) Credentials

  // resolved_region returns the region to use for signing. Order:
  //   1. explicit `c.region`
  //   2. parsed from `c.endpoint` when it follows the `s3.<region>.amazonaws.com` pattern
  //   3. `'auto'` for Cloudflare R2
  //   4. `'us-east-1'` (S3 historical default) when no endpoint is set
  pub fn (s Credentials) resolved_region() string

  // scheme returns 'http' or 'https' based on the endpoint's explicit scheme
  // when present, falling back to `insecure_http`. So all of these work:
  // - `endpoint: 'https://s3.example.com'` → https
  // - `endpoint: 's3.example.com'` → https (default)
  // - `endpoint: 'http://localhost:9000'` → http (auto-detected)
  // - `endpoint: 'localhost:9000', insecure_http: true` → http
  pub fn (s Credentials) scheme() string

  // validate ensures the credentials carry the minimum needed to sign a
  // request. Also rejects credentials / region / bucket / endpoint values that
  // contain CR or LF — those would let an attacker who controls *any* config
  // field smuggle headers into the Authorization line.
  pub fn (s Credentials) validate() !

  // delete removes the object. Idempotent: no error when the object is absent.
  pub fn (s File) delete() !

  // exists is a HEAD that converts 404 into `false`.
  pub fn (s File) exists() !bool

  // presign returns a presigned URL for this object. See `PresignOptions`.
  pub fn (s File) presign(opts PresignOptions) !string

  // read returns the full object body. For range reads, see `read_range`.
  pub fn (s File) read() ![]u8

  // read_range fetches `bytes=<begin>-<end_inclusive>` (HTTP Range semantics).
  // Use `end < 0` to read to end-of-file.
  pub fn (s File) read_range(begin i64, end i64) ![]u8

  // size returns the Content-Length, in bytes.
  pub fn (s File) size() !i64

  // stat returns object metadata (size / etag / last-modified / content-type).
  pub fn (s File) stat() !Stat

  // text is a UTF-8 convenience over `read`.
  pub fn (s File) text() !string

  // write uploads `data` as the entire object body.
  pub fn (s File) write(data []u8, opts PutOptions) !

  // write_string is a UTF-8 convenience over `write`.
  pub fn (s File) write_string(s string, opts PutOptions) !

  // abort cancels the in-flight upload. Idempotent.
  pub fn (s MultipartUploader) abort() !

  // complete finalises the upload. After this call the object is visible.
  pub fn (s MultipartUploader) complete() !

  // upload pushes one chunk as the next part. Each chunk MUST be at least
  // `min_part_size` (5 MiB) except the last one — that's an S3 invariant
  // the server enforces; we do not buffer for you.
  pub fn (s MultipartUploader) upload(data []u8) !

  // code returns a stable numeric code so callers can use `if err.code() == ...`.
  // We map a few well-known S3 codes; everything else returns 0 so callers fall
  // back to string comparison on `e.code`.
  pub fn (s S3Error) code() int

  // msg renders the error in a single line. Includes the S3 error code so users
  // can switch on it without parsing the prose. Path is appended when known.
  pub fn (s S3Error) msg() string

  // to_header_value renders the storage class as the on-wire string.
  pub fn (s StorageClass) to_header_value() string

  // Credentials.from_env reads credentials from environment variables, trying several
  // provider conventions in order so the same code works against many hosts
  // without reconfiguration. Each field is resolved independently; the first
  // non-empty value wins.
  //
  // Lookup order per field:
  // - key id: `S3_ACCESS_KEY_ID`, `AWS_ACCESS_KEY_ID`, `CELLAR_ADDON_KEY_ID`, `SCW_ACCESS_KEY`,
  //   `B2_APPLICATION_KEY_ID`, `R2_ACCESS_KEY_ID`, `SPACES_KEY`
  // - secret: `S3_SECRET_ACCESS_KEY`, `AWS_SECRET_ACCESS_KEY`, `CELLAR_ADDON_KEY_SECRET`,
  //   `SCW_SECRET_KEY`, `B2_APPLICATION_KEY`, `R2_SECRET_ACCESS_KEY`, `SPACES_SECRET`
  // - session: `S3_SESSION_TOKEN`, `AWS_SESSION_TOKEN`
  // - region: `S3_REGION`, `AWS_REGION`, `AWS_DEFAULT_REGION`, `SCW_DEFAULT_REGION`
  // - bucket: `S3_BUCKET`
  // - endpoint: `S3_ENDPOINT`, `AWS_ENDPOINT`, `AWS_ENDPOINT_URL`, `CELLAR_ADDON_HOST`,
  //   `B2_ENDPOINT`, `R2_ENDPOINT`, `SPACES_ENDPOINT`
  pub fn Credentials.from_env() Credentials

  // build_canonical_request assembles the canonical request string per
  // SigV4 §3.2. `path` and `query` MUST already be URI-encoded.
  pub fn build_canonical_request(method string, path string, query string, headers map[string]string, signed_headers string, payload_hash string) string

  // build_object_path produces the canonical URI path for a key.
  // Path style: `/<bucket>/<encoded-key>[+endpoint extra path]`
  // Virtual hosted: `/<encoded-key>`
  // Returns an error if neither bucket nor key is provided.
  // The key is forwarded byte-exact (only percent-encoded): S3 treats keys as
  // opaque identifiers, so `folder/`, `/x` and `a//b` all designate distinct
  // objects and must reach the wire as written.
  pub fn build_object_path(creds Credentials, bucket_override string, key string) !string

  // canonical_host resolves the on-the-wire host. Path-style addressing is
  // the default; virtual-hosted style uses `<bucket>.<endpoint-host>`. If no
  // endpoint is configured we fall back to `s3.<region>.amazonaws.com` (the
  // canonical default for clients pointed at AWS S3 itself).
  pub fn canonical_host(creds Credentials, bucket_override string) string

  // canonical_query_string sorts query params by key (then by value if the same
  // key appears twice — we don't here) and joins them as `k=v&k=v` with values
  // already URI-encoded.
  pub fn canonical_query_string(params map[string]string) string

  // contains_crlf returns true if `value` contains a CR or LF byte. Header
  // values that pass user-provided strings (ACL, content-type, …) MUST be
  // checked to prevent HTTP header injection (CRLF smuggling).
  pub fn contains_crlf(value string) bool

  // decode_xml_entities decodes the five predefined XML entities. We don't try
  // to handle arbitrary `&#nn;` sequences because S3 only ever uses these five.
  pub fn decode_xml_entities(s string) string

  // derive_signing_key implements the four-step HMAC chain that produces the
  // SigV4 signing key. The result is cacheable per (secret, date, region,
  // service) tuple — left to the caller to memoize if needed.
  pub fn derive_signing_key(secret string, date string, region string, service string) []u8

  // extract_xml_tag returns the inner text of `<tag>...</tag>` (first match,
  // case-sensitive) with the five predefined XML entities decoded, or '' if
  // the tag is absent.
  pub fn extract_xml_tag(body string, tag string) string

  // fetch is a `fetch('s3://bucket/key', { ... })`-style helper.
  //
  // For example:
  //
  // ```v ignore
  // resp := s3.fetch('s3://my-bucket/path/to/file.txt')!
  // resp := s3.fetch('s3://my-bucket/key', method: .put, body: 'hello'.bytes())!
  // resp := s3.fetch('s3://key', method: .get, credentials: s3.Credentials{ bucket: 'b', ... })!
  // ```
  //
  // The URL must use the `s3://` scheme. Anything else is rejected outright
  // (avoids accidentally calling a real HTTP endpoint with S3 credentials).
  pub fn fetch(url string, opts FetchOptions) !FetchResponse

  // format_amz_date returns the basic ISO-8601 timestamp used by SigV4
  // (`YYYYMMDDTHHMMSSZ`). `t` is assumed to be in UTC.
  pub fn format_amz_date(t time.Time) string

  // guess_region derives the SigV4 region from an endpoint URL. Public so it
  // can be reused by the higher-level Client for log / inspect output.
  pub fn guess_region(endpoint string) string

  // hmac_sha256 wraps `crypto.hmac.new` for HMAC-SHA-256 with the V stdlib's
  // type signature (a hash function that returns `[]u8`).
  pub fn hmac_sha256(key []u8, data []u8) []u8

  // info_string returns a one-line build-time identification, useful in
  // User-Agent strings or `--version` output.
  pub fn info_string() string

  // new_client builds a Client. Pass an empty Credentials to fall back to env vars.
  pub fn new_client(creds Credentials) Client

  // new_error builds an S3Error from a code + message. Use this for client-side
  // validation failures (missing creds, invalid path, etc.).
  pub fn new_error(code string, message string) IError

  // new_http_error wraps an HTTP-level failure. Body is the raw response body
  // — `parse_xml_error` is responsible for digging out the structured
  // `<Error>` envelope when the server returns one.
  pub fn new_http_error(status int, path string, body string) IError

  // normalize_method uppercases and validates the HTTP method.
  pub fn normalize_method(m string) ?string

  // parse_acl returns the matching Acl from a wire string.
  // Returns `.unset` when the input is empty or unknown so the caller can ignore it.
  pub fn parse_acl(s string) Acl

  // parse_list_response is hand-rolled XML extraction. ListObjectsV2 uses a
  // rigid structure with no attributes we care about, so a tag scanner beats
  // pulling in the full XML decoder both in code size and predictability
  // against malformed input.
  pub fn parse_list_response(body string) !ListResult

  // parse_s3_url splits `s3://bucket/key/with/slashes` into (bucket, key).
  //
  // Special case: `s3://key` (no second path component) returns ('', 'key') —
  // the caller is then expected to provide the bucket via credentials.
  pub fn parse_s3_url(url string) !(string, string)

  // presign_url returns a fully-formed `https://...` URL signed via SigV4
  // query-string parameters. The URL is valid until `now + expires_in`.
  pub fn presign_url(creds Credentials, req PresignRequest) !string

  // redact_url strips query strings before logging. Used in error messages so
  // presigned-URL-style query params (which can contain credentials) aren't
  // leaked into logs.
  pub fn redact_url(url string) string

  // sha256_hex returns the lowercase hex digest of `data`.
  pub fn sha256_hex(data []u8) string

  // sign_request builds the SigV4 Authorization header for an HTTP request.
  //
  // The returned `SignedRequest.headers` is the full set the caller must send
  // (excluding `Content-Length`, which the HTTP client adds itself). Adding,
  // removing, or mutating a header after signing will break the signature.
  pub fn sign_request(creds Credentials, req SignRequest) !SignedRequest

  // strip_slashes removes leading and trailing '/' or '\\' separators. S3
  // canonical paths must contain a single leading slash, no trailing one.
  pub fn strip_slashes(s string) string

  // to_hex_lower formats raw bytes as their lowercase hex string. Used for
  // SHA-256 digests inside SigV4 (the spec requires lowercase).
  pub fn to_hex_lower(data []u8) string

  // uri_encode performs RFC 3986 percent-encoding as required by Signature V4.
  // Only the unreserved set A–Z / a–z / 0–9 / '-' / '_' / '.' / '~' is preserved.
  // When `encode_slash` is false (used for object keys), '/' is left intact and
  // backslashes are normalized to '/' so Windows-style paths produce the same
  // canonical key. All other bytes are emitted as %XX with uppercase hex digits.
  pub fn uri_encode(input string, encode_slash bool) string

  // uri_encode_path encodes an S3 object key segment-aware: '/' is preserved
  // because S3 paths use it as the segment separator.
  pub fn uri_encode_path(path string) string

  // uri_encode_query encodes a value that will appear inside a query string.
  // Slashes must be percent-encoded.
  pub fn uri_encode_query(value string) string

  // validate_bucket_name applies the S3 bucket naming rules honoured by most
  // providers:
  //   - 3..63 chars
  //   - lowercase letters, digits, dots, hyphens only
  //   - must start/end with letter or digit
  //   - no consecutive dots, no `.-` / `-.`
  //   - cannot look like an IPv4 address
  //
  // Provider-specific reservations (e.g. `xn--`, `sthree-`) are intentionally
  // not checked here — they vary, so the server-side error is authoritative.
  pub fn validate_bucket_name(name string) !

  // BucketOptions configures bucket-level operations. `region_constraint`
  // lets `create_bucket` pin the bucket to a specific region (S3 sends a
  // `<CreateBucketConfiguration>` body when this is non-empty).
  pub struct BucketOptions {
  pub:
    // Set acl when constructing `BucketOptions`. Used by `create_bucket()`.
    acl Acl
    // Set bucket when constructing `BucketOptions`. Used by `create_bucket()` and `delete_bucket()`.
    bucket string
    // Set region constraint when constructing `BucketOptions`. Used by `create_bucket()`.
    region_constraint string
  }

  // Client is the entry point for S3 operations. It carries default credentials
  // and tuneable HTTP behaviour; per-call overrides go through the option params
  // of each method. Instantiate once, reuse for many objects.
  pub struct Client {
  pub:
    // Credentials of `Client`. Used by `create_bucket()` and `delete_bucket()`.
    credentials Credentials

    // part_size is the multipart-upload chunk size in bytes (default 5 MiB,
    // the S3 minimum).
    part_size i64

    // queue_size is the intended parallel-upload concurrency for multipart
    // (currently sequential; reserved).
    queue_size int

    // read_timeout / write_timeout map onto V's net.http settings.
    // Defaults are generous because parts can be 5 MiB+ on slow links.
    read_timeout i64

    // retry is the number of retry attempts for failed uploads.
    retry int
    // Maximum time to wait for a single I/O operation before treating the connection as stalled. Defaults to `5 * 60 * time.second`.
    write_timeout i64
  }

  // CommonPrefix represents a "directory-like" prefix in a list result when a
  // delimiter is provided.
  pub struct CommonPrefix {
  pub:
    // Prefix of `CommonPrefix`. CommonPrefix represents a "directory-like" prefix in a list result when a delimiter is provided.
    prefix string
  }

  // Credentials carries the authentication material plus endpoint and addressing
  // preferences. It is intentionally kept small; defaults (region, endpoint, etc.)
  // are derived only when the request is signed, never stored implicitly, so the
  // same Credentials value can be reused across regions/endpoints.
  //
  // Field naming matches V conventions (snake_case). The `from_env` helper
  // recognises several provider conventions — see `from_env`.
  pub struct Credentials {
  pub:
    // Access key ID of `Credentials`. Example initializer: `access_key_id: 'K'`. Used by `new_client()` and `merge()`.
    access_key_id string
    // Bucket of `Credentials`. Example initializer: `bucket: 'b'`. Used by `build_object_path()` and `merge()`.
    bucket string

    // 'https://s3.fr-par.scw.cloud' or 'host:port' — host part is what gets signed
    endpoint string

    // permit `http://` endpoints (false by default — never silently downgrades)
    insecure_http bool
    // Region of `Credentials`. Used by `merge()` and `resolved_region()`.
    region string
    // Secret access key of `Credentials`. Example initializer: `secret_access_key: 'S'`. Used by `new_client()` and `merge()`.
    secret_access_key string
    // Session token of `Credentials`. Used by `merge()` and `validate()`.
    session_token string

    // when true, '<bucket>.<endpoint-host>' addressing
    virtual_hosted_style bool
  }

  // FetchOptions overlays an S3 endpoint over the `fetch` call. All fields
  // are optional; bucket and key are taken from the URL.
  pub struct FetchOptions {
  pub:
    // Set acl when constructing `FetchOptions`. Used by `fetch()`.
    acl Acl
    // Message content carried separately from the headers for `FetchOptions`. Used by `fetch()`.
    body []u8
    // Set cache control when constructing `FetchOptions`. Used by `fetch()`.
    cache_control string
    // Set content disposition when constructing `FetchOptions`. Used by `fetch()`.
    content_disposition string
    // Set content encoding when constructing `FetchOptions`. Used by `fetch()`.
    content_encoding string

    // content_type, acl, etc. are forwarded as-is when method is PUT/POST.
    content_type string
    // Set credentials when constructing `FetchOptions`. Used by `fetch()`.
    credentials Credentials
    // Controls hash payload for `FetchOptions`. Used by `fetch()`.
    hash_payload bool
    // HTTP method identifying the requested operation for `FetchOptions`. Defaults to `.get`. Used by `fetch()`.
    method http.Method
    // Set range when constructing `FetchOptions`. Used by `fetch()`.
    range string
    // Controls request payer for `FetchOptions`. Used by `fetch()`.
    request_payer bool
    // Set storage class when constructing `FetchOptions`. Used by `fetch()`.
    storage_class StorageClass
  }

  // FetchResponse is the simplified return type of `fetch`. It's intentionally
  // flat (no streaming yet) — easier to consume than V's `http.Response` and
  // surfaces the most useful fields.
  pub struct FetchResponse {
  pub:
    // Message content carried separately from the headers for `FetchResponse`. Iterate over `obj.body` or inspect `obj.body.len` before indexing.
    body []u8
    // Length of the content in bytes, which can differ from the number of characters in decoded text. Returned by `s3.fetch()`.
    content_length i64
    // Media type describing the data and optional encoding parameters, for example `text/plain`. Returned by `s3.fetch()`.
    content_type string
    // Opaque version identifier for the stored content. Use it for conditional requests without interpreting it as a checksum. Returned by `s3.fetch()`.
    etag string
    // Protocol metadata accompanying the message for `FetchResponse`. Look up individual entries by key or iterate over key-value pairs.
    headers map[string]string
    // Numeric response status. Check it before interpreting a response body as a successful result. Example initializer: `status_code: 200`.
    status_code int
  }

  // File is a reference to one S3 object. It holds no buffer; every method
  // round-trips to S3 (or generates a presigned URL for `presign`).
  //
  // Construct via `Client.file(...)` or directly with `File{ client: &c, key: '...' }`.
  pub struct File {
  pub:
    // Bucket of `File`. Used by `read()` and `text()`.
    bucket string
    // Client referenced by `File`. Ensure the referenced value remains valid while this field is in use. Used by `read()` and `text()`.
    client &Client
    // Lookup key identifying the entry in `File`. Used by `read()` and `text()`.
    key string
  }

  // FileOptions configures a File handle.
  pub struct FileOptions {
  pub:
    // Set bucket when constructing `FileOptions`. Used by `file()`.
    bucket string
  }

  // GetOptions configures a get / read call.
  pub struct GetOptions {
  pub:
    // Set bucket when constructing `GetOptions`. Used by `get()`.
    bucket string

    // e.g. 'bytes=0-1023' for partial downloads
    range string
    // Controls request payer for `GetOptions`. Used by `get()`.
    request_payer bool
    // Set version ID when constructing `GetOptions`. Used by `get()`.
    version_id string
  }

  // HttpResponse is the small subset of an HTTP response we surface to callers
  // of the lower-level helpers. `body` is the raw response body for non-stream
  // requests; `header` keeps V's typed Header for parsing.
  pub struct HttpResponse {
  pub:
    // Message content carried separately from the headers for `HttpResponse`.
    body string
    // Header of `HttpResponse`. HttpResponse is the small subset of an HTTP response we surface to callers of the lower-level helpers. `body` is the raw response body for non-stream requests; `header` keeps V's typed Header for parsing.
    header http.Header
    // Numeric response status. Check it before interpreting a response body as a successful result.
    status_code int
  }

  // ListOptions configures a ListObjectsV2 call. `bucket` overrides the client's
  // default; leave empty to use the client's bound bucket.
  pub struct ListOptions {
  pub:
    // Set bucket when constructing `ListOptions`. Used by `list()`.
    bucket string
    // Set continuation token when constructing `ListOptions`. Used by `list()`.
    continuation_token string
    // Set delimiter when constructing `ListOptions`. Used by `list()`.
    delimiter string

    // 'url' or empty
    encoding_type string
    // Controls fetch owner for `ListOptions`. Used by `list()`.
    fetch_owner bool

    // 0 means default (server picks 1000)
    max_keys int
    // Set prefix when constructing `ListOptions`. Used by `list()`.
    prefix string
    // Set start after when constructing `ListOptions`. Used by `list()`.
    start_after string
  }

  // ListResult aggregates a ListObjectsV2 response.
  // NextContinuationToken should be passed back as `continuation_token` to fetch the next page.
  pub struct ListResult {
  pub:
    // Common prefixes of `ListResult`. Iterate over `obj.common_prefixes` or inspect `obj.common_prefixes.len` before indexing.
    common_prefixes []CommonPrefix
    // Continuation token of `ListResult`. Returned by `s3.Client.list()` and `s3.parse_list_response()`.
    continuation_token string
    // Delimiter of `ListResult`. Returned by `s3.Client.list()` and `s3.parse_list_response()`.
    delimiter string
    // Whether `ListResult` is truncated. Returned by `s3.Client.list()` and `s3.parse_list_response()`.
    is_truncated bool
    // Key count of `ListResult`. Returned by `s3.Client.list()` and `s3.parse_list_response()`.
    key_count int
    // Maximum keys tracked by `ListResult`. Returned by `s3.Client.list()` and `s3.parse_list_response()`.
    max_keys int
    // Name identifying the `ListResult` entry in `net.s3`. Returned by `s3.Client.list()` and `s3.parse_list_response()`.
    name string
    // Next continuation token of `ListResult`. Returned by `s3.Client.list()` and `s3.parse_list_response()`.
    next_continuation_token string
    // Objects of `ListResult`. Iterate over `obj.objects` or inspect `obj.objects.len` before indexing.
    objects []ObjectInfo
    // Prefix of `ListResult`. Returned by `s3.Client.list()` and `s3.parse_list_response()`.
    prefix string
    // Start after of `ListResult`. Returned by `s3.Client.list()` and `s3.parse_list_response()`.
    start_after string
  }

  // MultipartUploader is a stateful handle to an in-flight multipart upload,
  // produced by `Client.start_multipart`. Use it when you want to push parts
  // generated on-the-fly (network sources, decompressors, anything you don't
  // want to materialise on disk):
  //
  // ```v ignore
  // mut up := c.start_multipart('key', s3.PutOptions{ content_type: 'application/octet-stream' })!
  // for chunk in chunks {
  // 	up.upload(chunk)!
  // }
  // up.complete()!
  // ```
  //
  // On error, `complete()` / `upload()` return without aborting. The caller
  // must invoke `abort()` themselves so that `defer { up.abort() or {} }`
  // remains an explicit, visible cleanup hook.
  pub struct MultipartUploader {
  }

  // ObjectInfo is one entry from a ListObjectsV2 response.
  pub struct ObjectInfo {
  pub:
    // Opaque version identifier for the stored content. Use it for conditional requests without interpreting it as a checksum.
    etag string
    // Lookup key identifying the entry in `ObjectInfo`. ObjectInfo is one entry from a ListObjectsV2 response.
    key string
    // Timestamp of the most recent content change reported by the storage service.
    last_modified string
    // Owner of `ObjectInfo`. Match the option or use `or { ... }` when the field is absent.
    owner ?Owner
    // Size of `ObjectInfo`. ObjectInfo is one entry from a ListObjectsV2 response.
    size i64
    // Storage class of `ObjectInfo`. ObjectInfo is one entry from a ListObjectsV2 response.
    storage_class string
  }

  // Owner identifies an S3 object owner — only populated when `fetch_owner` is true.
  pub struct Owner {
  pub:
    // Display name of `Owner`. Owner identifies an S3 object owner — only populated when `fetch_owner` is true.
    display_name string
    // Identifier used to distinguish this `Owner` from other entries. Owner identifies an S3 object owner — only populated when `fetch_owner` is true.
    id string
  }

  // PartRef is one ETag/PartNumber pair recorded during multipart upload.
  pub struct PartRef {
  pub:
    // Opaque version identifier for the stored content. Use it for conditional requests without interpreting it as a checksum. Pass to `s3.Client.complete_multipart()`.
    etag string
    // Part number of `PartRef`. Pass to `s3.Client.complete_multipart()`.
    part_number int
  }

  // PresignOptions controls presigned URL generation.
  pub struct PresignOptions {
  pub:
    // Set acl when constructing `PresignOptions`. Used by `presign()`.
    acl Acl

    // overrides the client's default bucket for this call
    bucket string
    // Set content disposition when constructing `PresignOptions`. Used by `presign()`.
    content_disposition string
    // Media type describing the data and optional encoding parameters, for example `text/plain`. Used by `presign()`.
    content_type string

    // seconds, 1..604800
    expires_in int
    // HTTP method identifying the requested operation for `PresignOptions`. Defaults to `.get`. Used by `presign()`.
    method http.Method
    // Controls request payer for `PresignOptions`. Used by `presign()`.
    request_payer bool
    // Set storage class when constructing `PresignOptions`. Used by `presign()`.
    storage_class StorageClass
  }

  // PresignRequest describes a presigned URL to generate. The output is a
  // self-contained URL — no extra headers are required at request time.
  pub struct PresignRequest {
  pub:

    // 1..604800 seconds (SigV4 hard limit is 7 days)
    expires_in int

    // additional signed query params (e.g. response-content-type, x-amz-acl)
    extra_query map[string]string
    // HTTP method identifying the requested operation for `PresignRequest`. This field is required when constructing the value. Used by `presign_url()`.
    method string

    // canonical URI (already URI-encoded)
    path string
    // Sign time of `PresignRequest`. Used by `presign_url()`.
    sign_time time.Time
  }

  // PutOptions configures a put / write call.
  pub struct PutOptions {
  pub:
    // Set acl when constructing `PutOptions`. Pass to `s3.Client.abort_multipart()` and `s3.Client.complete_multipart()`.
    acl Acl
    // Set bucket when constructing `PutOptions`. Used by `put()` and `initiate_multipart()`.
    bucket string
    // Set cache control when constructing `PutOptions`. Pass to `s3.Client.abort_multipart()` and `s3.Client.complete_multipart()`.
    cache_control string
    // Set content disposition when constructing `PutOptions`. Pass to `s3.Client.abort_multipart()` and `s3.Client.complete_multipart()`.
    content_disposition string
    // Set content encoding when constructing `PutOptions`. Pass to `s3.Client.abort_multipart()` and `s3.Client.complete_multipart()`.
    content_encoding string
    // Media type describing the data and optional encoding parameters, for example `text/plain`. Pass to `s3.Client.abort_multipart()` and `s3.Client.complete_multipart()`.
    content_type string

    // hash_payload, when true, computes SHA-256 of the body before signing
    // instead of using `UNSIGNED-PAYLOAD`. Slightly stronger integrity guarantee
    // at the cost of one full body scan.
    hash_payload bool
    // Controls request payer for `PutOptions`. Pass to `s3.Client.abort_multipart()` and `s3.Client.complete_multipart()`.
    request_payer bool
    // Set storage class when constructing `PutOptions`. Pass to `s3.Client.abort_multipart()` and `s3.Client.complete_multipart()`.
    storage_class StorageClass
  }

  // S3Error is the structured error returned for every signing or service
  // failure. `code` is stable (e.g. `NoSuchKey`, `MissingCredentials`),
  // `message` is human-readable, `status` is the HTTP status (0 for
  // client-side errors), and `path` is the offending object key when known.
  //
  // V's `IError` interface only requires `msg()` and `code()`, so this type can
  // be returned via `!T` and inspected with type-assertion / `as`.
  pub struct S3Error {
  pub:
    // Code of `S3Error`. Example initializer: `code: 'NoSuchKey'`. Used by `msg()`.
    code string
    // Message of `S3Error`. Example initializer: `message: 'object missing'`. Used by `msg()`.
    message string
    // Path component of the target resource for `S3Error`. Used by `msg()`.
    path string

    // S3 RequestId, useful for support tickets
    request_id string

    // S3's <Resource> field, when present
    resource string
    // Result status reported by the peer for `S3Error`. Example initializer: `status: 404`. Used by `msg()` and `code()`.
    status int
  }

  // SignRequest describes the request to sign. The signer is intentionally
  // agnostic of HTTP option semantics (ACL, storage class, …) — the caller
  // pre-fills `extra_headers` with whatever it intends to send. That keeps the
  // signer pure and easy to test against published SigV4 reference vectors.
  pub struct SignRequest {
  pub:

    // lowercase keys, raw values — will be added to canonical/signed set
    extra_headers map[string]string

    // GET, PUT, POST, DELETE, HEAD
    method string

    // canonical URI (already URI-encoded, kept as-is)
    path string

    // hex SHA-256 of body or `unsigned_payload`
    payload_hash string

    // canonical query string (sorted, encoded; no leading '?')
    query string

    // when omitted (Time{}) we use time.utc()
    sign_time time.Time
  }

  // SignedRequest is the output of header signing.
  pub struct SignedRequest {
  pub:

    // YYYYMMDDTHHMMSSZ
    amz_date string

    // ready-to-send Authorization header value
    authorization string

    // ALL headers that MUST be sent for the signature to verify
    headers map[string]string

    // host[:port], suitable for the Host header
    host string

    // canonical HTTP method that was signed (GET, PUT, …)
    method string

    // scheme://host<extra_path>/<bucket>/<key>?<query>
    url string
  }

  // Stat is the result of HEAD-ing an object.
  pub struct Stat {
  pub:

    // MIME type
    content_type string

    // unquoted ETag (server returns it wrapped in quotes; we strip them)
    etag string

    // RFC 1123 date as returned by S3
    last_modified string

    // Content-Length in bytes
    size i64
  }

  // StatOptions configures stat / size / exists checks.
  pub struct StatOptions {
  pub:
    // Set bucket when constructing `StatOptions`. Used by `stat()` and `delete()`.
    bucket string
    // Controls request payer for `StatOptions`. Used by `stat()` and `delete()`.
    request_payer bool
  }
