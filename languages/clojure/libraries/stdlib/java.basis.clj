;; The lib basis includes which libraries and versions were loaded both for direct dependencies and transitive dependencies, as well as the classpath and possibly other information from the resolution process. This basis will be known if the runtime was started by the Clojure CLI.
(ns clojure.java.basis)
  (defn ^Object initial-basis "Initial runtime basis at launch, nil if unknown (process not started by CLI)" [])
  (defn ^Object current-basis "Return the current basis, which may have been modified since runtime launch." [])
