;; Macros that expand to repeated copies of a template expression.
(ns clojure.template)
  (defn ^Object apply-template "For use in macros. argv is an argument list, as in defn. expr is a quoted expression using the symbols in argv. values is a sequence of values to be used for the arguments." [argv expr values])
  (defn ^Object do-template "Repeatedly copies expr (in a do block) for each group of arguments in values. values are automatically partitioned by the number of arguments in argv, an argument vector as in defn." [argv expr & values])
