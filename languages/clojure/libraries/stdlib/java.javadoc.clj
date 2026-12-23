;; A repl helper to quickly open javadocs.
(ns clojure.java.javadoc)
  (defn ^Object add-local-javadoc "Adds to the list of local Javadoc paths." [path])
  (defn ^Object add-remote-javadoc "Adds to the list of remote Javadoc URLs. package-prefix is the beginning of the package name that has docs at this URL." [package-prefix url])
  (defn ^Object javadoc-url "Searches for a URL for the given class name. Tries *local-javadocs* first, then *remote-javadocs*. Returns a string." [classname])
  (defn ^Object javadoc "Opens a browser window displaying the javadoc for the argument. Tries *local-javadocs* first, then *remote-javadocs*." [class-or-object])
