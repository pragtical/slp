// `yaml` provides a pure-V YAML reader and writer for common configuration files. It supports nested mappings, sequences, flow-style collections, block scalars, tree access through `yaml.Any`, and generic struct encode/decode. Parsing returns an error above 64 nested collections; with aliases, it also rejects more than 1,000,000 expanded values or JSON/YAML output exceeding the source size by 16 MiB. `encode` may emit JSON deeper than this limit, but the parser rejects that output.
module yaml

  // null is an instance of `Null`, to ease comparisons with it.
  pub const null

  // array returns `Any` as an array.
  pub fn (s Any) array() []Any

  // as_map returns `Any` as a map.
  pub fn (s Any) as_map() map[string]Any

  // as_strings returns the contents of the array as `[]string`.
  pub fn (s Any) as_strings() []string

  // bool returns `Any` as a `bool`.
  pub fn (s Any) bool() bool

  // default_to returns `value` when `a` is `Null`.
  pub fn (s Any) default_to(value Any) Any

  // f64 returns `Any` as an `f64`.
  pub fn (s Any) f64() f64

  // i64 returns `Any` as an `i64`.
  pub fn (s Any) i64() i64

  // int returns `Any` as an `int`.
  pub fn (s Any) int() int

  // str returns a display-friendly string form of `Any`.
  pub fn (s Any) str() string

  // string returns `Any` as a string when possible, or a YAML representation otherwise.
  pub fn (s Any) string() string

  // to_json converts `Any` to JSON.
  pub fn (s Any) to_json() string

  // to_yaml converts a YAML array to YAML text.
  pub fn (s Any) to_yaml() string

  // u64 returns `Any` as a `u64`.
  pub fn (s Any) u64() u64

  // value queries a value from the current node using dotted keys and array indices.
  pub fn (s Any) value(key string) Any

  // value_opt queries a value from the current node and returns an error when missing.
  // A YAML key whose value is the explicit `null` literal returns that `Null`
  // (it is not treated as missing); only an absent key or a non-traversable
  // path raises an error.
  pub fn (s Any) value_opt(key string) !Any

  // decode decodes the YAML document into the target type `T`. An empty
  // document (parsed as the YAML 1.2 null node) decodes to a default-initialized
  // `T`, matching the common "empty config file = use defaults" idiom.
  pub fn (s Doc) decode() !T

  // to_any converts the YAML document to `yaml.Any`.
  pub fn (s Doc) to_any() Any

  // to_json converts the YAML document to JSON.
  pub fn (s Doc) to_json() string

  // to_yaml converts the YAML document back to YAML text.
  pub fn (s Doc) to_yaml() string

  // value queries a value from the YAML document.
  // `key` supports dotted keys and array indexing like `servers[0].host`.
  pub fn (s Doc) value(key string) Any

  // value_opt queries a value from the YAML document and returns an error when missing.
  pub fn (s Doc) value_opt(key string) !Any

  // as_strings returns the contents of the map as `map[string]string`.
  pub fn (s mapAny) as_strings() map[string]string

  // to_yaml converts a YAML map to YAML text.
  pub fn (s mapAny) to_yaml() string

  // value queries a value from the map.
  pub fn (s mapAny) value(key string) Any

  // decode decodes YAML text into the target type `T`.
  // The generic encode/decode path uses `json2` for field parity.
  pub fn decode(yaml_text string) !T

  // decode_file decodes the YAML file at `path` into the target type `T`.
  pub fn decode_file(path string) !T

  // encode encodes the value `value` into a YAML string.
  // The generic encode/decode path uses `json2` for field parity.
  pub fn encode(value T) string

  // encode_file encodes `value` as YAML and writes it to `path`.
  pub fn encode_file(path string, value T) !

  // parse_file parses the YAML file at `path`.
  pub fn parse_file(path string) !Doc

  // parse_text parses the YAML document provided in `text`.
  pub fn parse_text(text string) !Doc

  // Doc is a parsed YAML document.
  pub struct Doc {
  pub:
    // Root of `Doc`. Used by `decode()` and `to_any()`.
    root Any
  }

  // Null is a simple representation of the YAML `null` value.
  pub struct Null {
  }

  // Any is the tree representation used by the YAML module.
  pub type Any
