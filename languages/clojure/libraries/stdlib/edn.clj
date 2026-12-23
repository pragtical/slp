;; edn reading.
(ns clojure.edn)
  (defn ^Object read "Reads the next object from stream, which must be an instance of java.io.PushbackReader or some derivee. stream defaults to the current value of *in*." [])
  (defn ^Object read-string "Reads one object from the string s. Returns nil when s is nil or empty." [s])
