import std/json

## This module implements a simple high performance `JSON`:idx: parser. JSON (JavaScript Object Notation) is a lightweight data-interchange format that is easy for humans to read and write (unlike XML). It is easy for machines to parse and generate. JSON is based on a subset of the JavaScript Programming Language, Standard ECMA-262 3rd Edition - December 1999.
module json

  ## Creates a new `JString JsonNode`.
  proc newJString*(s: string): JsonNode

  ## Creates a new `JInt JsonNode`.
  proc newJInt*(n: BiggestInt): JsonNode

  ## Creates a new `JFloat JsonNode`.
  proc newJFloat*(n: float): JsonNode

  ## Creates a new `JBool JsonNode`.
  proc newJBool*(b: bool): JsonNode

  ## Creates a new `JNull JsonNode`.
  proc newJNull*(): JsonNode

  ## Creates a new `JObject JsonNode`
  proc newJObject*(): JsonNode

  ## Creates a new `JArray JsonNode`
  proc newJArray*(): JsonNode

  ## Retrieves the string value of a `JString JsonNode`.
  proc getStr*(n: JsonNode, default: string = ""): string

  ## Retrieves the int value of a `JInt JsonNode`.
  proc getInt*(n: JsonNode, default: int = 0): int

  ## Retrieves the BiggestInt value of a `JInt JsonNode`.
  proc getBiggestInt*(n: JsonNode, default: BiggestInt = 0): BiggestInt

  ## Retrieves the float value of a `JFloat JsonNode`.
  proc getFloat*(n: JsonNode, default: float = 0.0): float

  ## Retrieves the bool value of a `JBool JsonNode`.
  proc getBool*(n: JsonNode, default: bool = false): bool

  ## Retrieves the array of a `JArray JsonNode`.
  proc getElems*(n: JsonNode, default: seq[JsonNode] = @[]): seq[JsonNode]

  ## Adds `child` to a JArray node `father`.
  proc add*(father, child: JsonNode)

  ## Sets a field from a `JObject`.
  proc add*(obj: JsonNode, key: string, val: JsonNode)
  ## Compute the hash for a JSON node
  proc hash*(n: OrderedTable[string, JsonNode]): Hash

  ## Compute the hash for a JSON node
  proc hash*(n: JsonNode): Hash
  ## Compute the hash for a JSON node
  proc hash*(n: OrderedTable[string, JsonNode]): Hash

  ## If `n` is a `JArray`, it returns the number of elements. If `n` is a `JObject`, it returns the number of pairs. Else it returns 0.
  proc len*(n: JsonNode): int

  ## Checks if `key` exists in `node`.
  proc hasKey*(node: JsonNode, key: string): bool

  ## Checks if `key` exists in `node`.
  proc contains*(node: JsonNode, key: string): bool

  ## Checks if `val` exists in array `node`.
  proc contains*(node: JsonNode, val: JsonNode): bool

  ## Gets a field from a `node`. If `node` is nil or not an object or value at `key` does not exist, returns nil
  proc getOrDefault*(node: JsonNode, key: string): JsonNode

  ## Deletes `obj[key]`.
  proc delete*(obj: JsonNode, key: string)

  ## Performs a deep copy of `p`.
  proc copy*(p: JsonNode): JsonNode

  ## Converts a string `s` to its JSON representation without quotes. Appends to `result`.
  proc escapeJsonUnquoted*(s: string; result: var string)

  ## Converts a string `s` to its JSON representation without quotes.
  proc escapeJsonUnquoted*(s: string): string

  ## Converts a string `s` to its JSON representation with quotes. Appends to `result`.
  proc escapeJson*(s: string; result: var string)

  ## Converts a string `s` to its JSON representation with quotes.
  proc escapeJson*(s: string): string

  ## Converts `node` to its JSON Representation, without regard for human readability. Meant to improve `$` string conversion performance.
  proc toUgly*(result: var string, node: JsonNode)

  ## Returns a JSON Representation of `node`, with indentation and on multiple lines.
  proc pretty*(node: JsonNode, indent = 2): string

  ## Iterator for the items of `node`. `node` has to be a JArray.
  iterator items*(node: JsonNode): JsonNode

  ## Iterator for the items of `node`. `node` has to be a JArray. Items can be modified.
  iterator mitems*(node: var JsonNode): var JsonNode

  ## Iterator for the child elements of `node`. `node` has to be a JObject.
  iterator pairs*(node: JsonNode): tuple[key: string, val: JsonNode]

  ## Iterator for the keys in `node`. `node` has to be a JObject.
  iterator keys*(node: JsonNode): string

  ## Iterator for the child elements of `node`. `node` has to be a JObject. Values can be modified
  iterator mpairs*(node: var JsonNode): tuple[key: string, val: var JsonNode]

  ## Parses from a stream `s` into `JsonNodes`. `filename` is only needed for nice error messages. The JSON fragments are separated by whitespace. This can be substantially faster than the comparable loop `for x in splitWhitespace(s): yield parseJson(x)`. This closes the stream `s` after it's done.
  iterator parseJsonFragments*(s: Stream, filename: string = ""; rawIntegers = false, rawFloats = false): JsonNode

  ## Parses from a stream `s` into a `JsonNode`. `filename` is only needed for nice error messages. If `s` contains extra data, it will raise `JsonParsingError`. This closes the stream `s` after it's done. If `rawIntegers` is true, integer literals will not be converted to a `JInt` field but kept as raw numbers via `JString`.
  proc parseJson*(s: Stream, filename: string = ""; rawIntegers = false, rawFloats = false): JsonNode

  ## internal only, do not use
  macro isRefSkipDistinct*(arg: typed): untyped

  ## `Unmarshals`:idx: the specified node into the object type specified.
  proc to*(node: JsonNode, t: typedesc[T]): T
