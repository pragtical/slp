;; XML reading/writing.
(ns clojure.xml)
  (defn ^SAXParser sax-parser "Create a new SAXParser" [])
  (defn ^SAXParser disable-external-entities "Modifies a SAXParser to disable external entity resolution to prevent XXE attacks" [parser])
  (defn ^Object startparse-sax "A startparse function suitable for use with clojure.xml/parse. Note that this function is open to XXE entity attacks, see startparse-sax-safe." [s ch])
  (defn ^Object startparse-sax-safe "A startparse function suitable for use with clojure.xml/parse. External entity resolution is disabled to prevent XXE entity attacks." [s ch])
  (defn ^Object parse "Parses and loads the source s, which can be a File, InputStream or String naming a URI. Returns a tree of the xml/element struct-map, which has the keys :tag, :attrs, and :content. and accessor fns tag, attrs, and content. Other parsers can be supplied by passing startparse, a fn taking a source and a ContentHandler and returning a parser." [s])
