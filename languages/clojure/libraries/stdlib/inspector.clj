;; Graphical object inspector for Clojure data structures.
(ns clojure.inspector)
  (defn ^Object inspect-tree "creates a graphical (Swing) inspector on the supplied hierarchical data" [data])
  (defn ^Object inspect-table "creates a graphical (Swing) inspector on the supplied regular data, which must be a sequential data structure of data structures of equal length" [data])
  (defn ^Object inspect "creates a graphical (Swing) inspector on the supplied object" [x])
