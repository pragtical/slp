;; Conveniently launch a sub-process providing its stdin and collecting its stdout
(ns clojure.java.shell)
  (defn ^Object with-sh-dir "Sets the directory for use with sh, see sh for details." [dir & forms])
  (defn ^Object with-sh-env "Sets the environment for use with sh, see sh for details." [env & forms])
  (defn ^Object sh "Passes the given strings to Runtime.exec() to launch a sub-process." [& args])
