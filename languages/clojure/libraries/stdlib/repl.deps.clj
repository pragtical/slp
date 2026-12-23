;; clojure.repl.deps provides facilities for dynamically modifying the available libraries in the runtime when running at the REPL, without restarting
(ns clojure.repl.deps)
  (defn ^Object add-libs "Given lib-coords, a map of lib to coord, will resolve all transitive deps for the libs together and add them to the repl classpath, unlike separate calls to add-lib." [lib-coords])
  (defn ^Object add-lib "Given a lib that is not yet on the repl classpath, make it available by downloading the library if necessary and adding it to the classloader. Libs already on the classpath are not updated. Requires a valid parent DynamicClassLoader." [lib coord])
  (defn ^Object sync-deps "Calls add-libs with any libs present in deps.edn but not yet present on the classpath." [& {:as opts}])
