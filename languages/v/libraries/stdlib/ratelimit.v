// `new_token_bucket(rate_per_sec: 100.0, burst: 20)` creates a thread-safe token bucket. The bucket starts full; `allow()` consumes one token or returns false when empty. Tokens refill at the positive, finite `rate_per_sec`, capped at the positive `burst` capacity. `stats()` returns the numbers of allowed and denied requests.
module ratelimit

  // allow consumes one token if available, refilling first from the elapsed
  // time. It returns false (counted in stats) when empty.
  pub fn (s TokenBucket) allow() bool

  // stats returns the allowed/denied counters.
  pub fn (s TokenBucket) stats() BucketStats

  // new_token_bucket creates a full bucket reading a monotonic millisecond clock.
  pub fn new_token_bucket(config TokenBucketConfig) &TokenBucket

  // new_token_bucket_with_clock is new_token_bucket with an injectable
  // millisecond clock, for deterministic tests and custom time sources.
  pub fn new_token_bucket_with_clock(config TokenBucketConfig, now fn () i64) &TokenBucket

  // BucketStats counts allowed and denied requests.
  pub struct BucketStats {
  pub:
    // Number of requests admitted by this token bucket since the counters were initialized.
    allowed u64
    // Number of requests rejected because the token bucket lacked sufficient credit.
    denied u64
  }

  // TokenBucket is a thread-safe token-bucket rate limiter: tokens refill at
  // rate_per_sec up to burst, and each allowed request costs one token. It is
  // the V-idiomatic equivalent of .NET's token-bucket limiter, for veb/fasthttp
  // handlers and metered API clients.
  pub struct TokenBucket {
  }

  // TokenBucketConfig configures a TokenBucket.
  pub struct TokenBucketConfig {
  pub:

    // maximum burst: bucket capacity and initial tokens
    burst int

    // sustained rate in tokens (requests) per second
    rate_per_sec f64
  }
