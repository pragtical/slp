// Use `import toml.input` for input support. The module provides `Config`.
module input

  // read_input returns either Config.text or the read file contents of Config.file_path
  // depending on which one is not empty.
  pub fn (s Config) read_input() !string

  // Config is used to configure input to the toml module.
  // Only one of the fields `text` and `file_path` is allowed to be set at time of configuration.
  pub struct Config {
  pub:

    // '/path/to/file.toml'
    file_path string

    // TOML text
    text string
  }
