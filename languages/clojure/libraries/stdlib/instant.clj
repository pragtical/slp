;; Read timestamp literals into date and time values. Choose the reader for the precision and representation your application needs.
(ns clojure.instant)
  (defn ^Object parse-timestamp "Parse a string containing an RFC3339-like like timestamp." [new-instant cs])
  (defn ^Object validated "Return a function which constructs an instant by calling constructor after first validating that those arguments are in range and otherwise plausible. The resulting function will throw an exception if called with invalid arguments." [new-instance])
  (defn ^Object read-instant-date "To read an instant as a java.util.Date, bind *data-readers* to a map with this var as the value for the 'inst key. The timezone offset will be used to convert into UTC." [cs])
  (defn ^Object read-instant-calendar "To read an instant as a java.util.Calendar, bind *data-readers* to a map with this var as the value for the 'inst key. Calendar preserves the timezone offset." [cs])
  (defn ^Object read-instant-timestamp "To read an instant as a java.sql.Timestamp, bind *data-readers* to a map with this var as the value for the 'inst key. Timestamp preserves fractional seconds with nanosecond precision. The timezone offset will be used to convert into UTC." [cs])
