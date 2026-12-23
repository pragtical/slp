;; clojure.test extension for JUnit-compatible XML output.
(ns clojure.test.junit)
  (defn ^Object with-junit-output "Execute body with modified test-is reporting functions that write JUnit-compatible XML output." [& body])
