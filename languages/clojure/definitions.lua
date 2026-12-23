return {
  ["operators"] = { "/", ".", "/." },
  ["namespace_operators"] = { "/" },
  ["version"] = 1,
  ["language"] = "Clojure",
  ["files"] = { "%.clj$", "%.cljs$", "%.cljc$", "%.edn$", "%.bb$" },
  ["words"] = {
    ["keyword"] = "-> ->> alias and as-> binding case catch comment cond cond-> cond->> condp create-ns declare def definline definterface defmacro defmethod defmulti defn defn- defonce defprotocol defrecord defstruct deftype delay do doseq dosync dotimes doto extend extend-protocol extend-type finally fn fn* for future gen-class if if-let if-not if-some import in-ns lazy-cat lazy-seq let let* letfn load load-file locking loop loop* monitor-enter monitor-exit new ns or proxy quote recur refer reify require set! some-> some->> specify specify! throw time try use var when when-first when-let when-not when-some while with-open with-out-str with-redefs",
    ["literal"] = "false nil true",
  },
}
