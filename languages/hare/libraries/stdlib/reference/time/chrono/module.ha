use time::chrono;

// Import `time::chrono` to use these exported functions.
export namespace chrono {

  // Compares two `moment`s. Returns -1 if a precedes b, 0 if a and b are
  // simultaneous, or +1 if b precedes a.
  //
  // `tscmismatch` is returned if the `timescale`s of the two moments are
  // different.
  export fn compare(a: *moment, b: *moment) (i8 | tscmismatch);

  // Returns the `time::duration` between two `moment`s, from a to b.
  //
  // `tscmismatch` is returned if the `timescale`s of the two moments are
  // different.
  export fn diff(a: *moment, b: *moment) (time::duration | tscmismatch);

  // Adds a `time::duration` to a `moment` with `time::add`.
  export fn add(m: *moment, x: time::duration) moment;

  // Converts an `error` into a human-friendly string. The result may be
  // statically allocated.
  export fn strerror(e: error) const str;

  // Creates a new `moment`.
  export fn new(tsc: *timescale, t: time::instant) moment;

  // Extracts the `time::instant` of the given `moment`.
  export fn to_instant(m: moment) time::instant;

  // Converts a `moment` from one `timescale` to the next exhaustively.
  // The final conversion result is returned. For each considered pair of
  // timescales, if neither implements conversion from the first to the second, a
  // two-step intermediary `tai` conversion will occur. If given zero
  // timescales, the given moment is returned. The caller must free the result.
  export fn convert(m: moment, tscs: *timescale...) ([]moment | nomem);

}
