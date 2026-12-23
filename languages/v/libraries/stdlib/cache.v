// `new_lruK, V` creates a least-recently-used cache with a positive capacity. `put` inserts or replaces a value; `get` returns an option and promotes a hit. `get_or_compute` calls its factory only on a miss. `contains` does not change recency. `delete` reports whether a key was present, and `len` counts stored entries. Recency maintenance is linear in the number of cached entries.
module cache

  // contains reports whether key is cached, without affecting recency.
  pub fn (s Lru) contains(key K) bool

  // delete removes key, returning false if it was absent.
  pub fn (s Lru) delete(key K) bool

  // get returns the value for key and promotes it to most-recently-used,
  // or none if absent.
  pub fn (s Lru) get(key K) ?V

  // get_or_compute returns the cached value, computing and storing it on a miss.
  pub fn (s Lru) get_or_compute(key K, f fn () V) V

  // len returns the number of cached entries.
  pub fn (s Lru) len() int

  // put stores value, evicting least-recently-used entries while over capacity.
  pub fn (s Lru) put(key K, value V)

  // delete removes key, returning false if it was absent.
  pub fn (s Ttl) delete(key K) bool

  // get returns the value for key, or none if absent or expired (expired
  // entries are removed on access).
  pub fn (s Ttl) get(key K) ?V

  // len returns the number of stored entries, including not-yet-purged expired
  // ones (use purge_expired for an exact live count).
  pub fn (s Ttl) len() int

  // purge_expired removes all expired entries, returning how many were removed.
  pub fn (s Ttl) purge_expired() int

  // set stores value, (re)starting its ttl.
  pub fn (s Ttl) set(key K, value V)

  // new_lru creates an Lru holding at most cap entries.
  pub fn new_lru(cap int) Lru[K, V]

  // new_ttl creates a Ttl expiring entries ttl after each set.
  pub fn new_ttl(ttl time.Duration) Ttl[K, V]

  // new_ttl_with_clock is new_ttl with an injectable millisecond clock,
  // for tests and custom time sources.
  pub fn new_ttl_with_clock(ttl time.Duration, now fn () i64) Ttl[K, V]

  // Lru[K, V] is a capacity-bounded least-recently-used cache: reads promote
  // entries and inserts beyond capacity evict the stalest entry first. It is
  // single-threaded; share it across threads behind a mutex or channel.
  // It covers the `functools.lru_cache` / .NET `MemoryCache` use case.
  pub struct Lru {
  }

  // Ttl[K, V] is a time-to-live cache: entries disappear after ttl elapses.
  // Expiry uses millisecond timestamps from now (a monotonic clock by default), so a
  // fake clock can be injected for deterministic tests. Single-threaded.
  pub struct Ttl {
  }
