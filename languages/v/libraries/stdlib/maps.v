// `maps` is a module that provides utility functions to make working with maps easier.
module maps

  // add_many counts every item once.
  pub fn (s Counter) add_many(items []T)

  // dec removes one occurrence of key.
  pub fn (s Counter) dec(key T)

  // get returns the count of key (0 if never seen).
  pub fn (s Counter) get(key T) int

  // inc adds one occurrence of key.
  pub fn (s Counter) inc(key T)

  // most_common returns up to n entries ordered by descending count.
  pub fn (s Counter) most_common(n int) []CounterEntry[T]

  // total returns the sum of all counts.
  pub fn (s Counter) total() int

  // get returns the value for key, creating it with the factory on first access.
  pub fn (s DefaultMap) get(key K) V

  // get_opt returns the value for key, or none if absent (no creation).
  pub fn (s DefaultMap) get_opt(key K) ?V

  // len returns the number of stored keys.
  pub fn (s DefaultMap) len() int

  // set stores value under key.
  pub fn (s DefaultMap) set(key K, value V)

  // filter filters map entries by the given predicate function
  pub fn filter(m map[K]V, f fn (key K, val V) bool) map[K]V

  // flat_map maps map entries into arrays and flattens into a one-dimensional array
  pub fn flat_map(m map[K]V, f fn (key K, val V) []I) []I

  // from_array maps array into map with index to element per entry
  pub fn from_array(array []T) map[int]T

  // invert returns a new map, created by swapping key to value and vice versa for each entry.
  pub fn invert(m map[K]V) map[V]K

  // merge produces a map, that is the result of merging the first map `m1`,
  // with the second map `m2`. If a key exists in both maps, the value from m2,
  // will override the value from m1.
  // The original maps `m1` and `m2`, will not be modified. The return value is a new map.
  pub fn merge(m1 map[K]V, m2 map[K]V) map[K]V

  // merge_in_place merges all elements of `m2` into the mutable map `m1`.
  // If a key exists in both maps, the value from `m1` will be overwritten by the
  // value from `m2`.
  // Note that this function modifes `m1`, while `m2` will not be.
  pub fn merge_in_place(mut m1 map[K]V, m2 map[K]V)

  // new_counter creates an empty Counter.
  pub fn new_counter() Counter[T]

  // new_default_map creates an empty DefaultMap using factory for new keys.
  pub fn new_default_map(factory fn () V) DefaultMap[K, V]

  // to_array maps map entries into one-dimensional array
  pub fn to_array(m map[K]V, f fn (key K, val V) I) []I

  // to_map maps map entries into new entries and constructs a new map
  pub fn to_map(m map[K]V, f fn (key K, val V) (X, Y)) map[X]Y

  // Counter counts occurrences of values. Missing keys count 0. It is the
  // V-idiomatic equivalent of Python's `collections.Counter`.
  pub struct Counter {
  }

  // CounterEntry is one counted item: key observed count times.
  pub struct CounterEntry {
  pub:
    // Number of units tracked by `CounterEntry`. Use this count when iterating over the corresponding data. Returned by `maps.Counter.most_common()`.
    count int
    // Lookup key identifying the entry in `CounterEntry`. Returned by `maps.Counter.most_common()`.
    key T
  }

  // DefaultMap is a map that creates missing entries with a factory closure on
  // first access. It is the V-idiomatic equivalent of Python's
  // `collections.defaultdict`.
  pub struct DefaultMap {
  }
