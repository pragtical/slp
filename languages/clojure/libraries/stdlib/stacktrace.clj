;; Print stack traces oriented towards Clojure, not Java.
(ns clojure.stacktrace)
  (defn ^Object root-cause "Returns the last 'cause' Throwable in a chain of Throwables." [tr])
  (defn ^Object print-trace-element "Prints a Clojure-oriented view of one element in a stack trace." [e])
  (defn ^Object print-throwable "Prints the class and message of a Throwable. Prints the ex-data map if present." [tr])
  (defn ^Object print-stack-trace "Prints a Clojure-oriented stack trace of tr, a Throwable. Prints a maximum of n stack frames (default: unlimited). Does not print chained exceptions (causes)." [tr])
  (defn ^Object print-cause-trace "Like print-stack-trace but prints chained exceptions (causes)." [tr])
  (defn ^Object e "REPL utility. Prints a brief stack trace for the root cause of the most recent exception." [])
