// Use `import toml.to` for to support. The module provides `json` and `json_any`.
module to

  // json returns `doa` as a JSON encoded string.
  pub fn json(doa DocOrAny) string

  // json_any returns `Any` as a `json2.Any` type.
  pub fn json_any(a toml.Any) json2.Any
