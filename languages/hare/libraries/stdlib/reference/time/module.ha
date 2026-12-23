use time;

// Import `time` to use these exported functions.
export namespace time {

  // Adds a `duration` to an `instant`, returning an instant further in the
  // future (given a positive duration), or further in the past (given a negative
  // duration).
  export fn add(i: instant, x: duration) instant;

  // Returns the `duration` from `instant` "a" to `instant` "b".
  export fn diff(a: instant, b: instant) duration;

  // Returns -1 if a precedes b, 0 if a and b are simultaneous, or +1 if b
  // precedes a.
  export fn compare(a: instant, b: instant) i8;

  // Scales the given `instant`'s scalar value by a factor 'f'. Make sure to
  // know what epoch you're dealing with.
  export fn mult(i: instant, f: f64) instant;

  // Creates a new `instant` using second and nanosecond values.
  // Nanosecond values outside the range 0 to 999,999,999 will cause an abort.
  export fn new(sec: i64, nsec: i64 = 0) instant;

  // Creates a new `instant` using a nanosecond value from an abitrary epoch.
  export fn from_nsec(nsec: i64) instant;

}
