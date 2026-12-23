;; Reflection on Host Types Alpha - subject to change.
(ns clojure.reflect)
  (defn ^Object type-reflect "Alpha - subject to change. Reflect on a typeref, returning a map with :bases, :flags, and :members. In the discussion below, names are always Clojure symbols." [typeref & options])
  (defn ^Object reflect "Alpha - subject to change. Reflect on the type of obj (or obj itself if obj is a class). Return value and options are the same as for type-reflect." [obj & options])
