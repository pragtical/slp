import std/parsecfg

## The `parsecfg` module implements a high performance configuration file parser. The configuration file's syntax is similar to the Windows `.ini` format, but much more powerful, as it is not a line based parser. String literals, raw string literals and triple quoted string literals are supported as in the Nim programming language.
module parsecfg

  ## Closes the parser `c` and its associated input stream.
  proc close*(c: var CfgParser)

  ## Gets the current column the parser has arrived at.
  proc getColumn*(c: CfgParser): int

  ## Gets the current line the parser has arrived at.
  proc getLine*(c: CfgParser): int

  ## Gets the filename of the file that the parser processes.
  proc getFilename*(c: CfgParser): string

  ## Returns a properly formatted error message containing current line and column information.
  proc errorStr*(c: CfgParser, msg: string): string

  ## Returns a properly formatted warning message containing current line and column information.
  proc warningStr*(c: CfgParser, msg: string): string

  ## Returns a properly formatted warning message containing that an entry is ignored.
  proc ignoreMsg*(c: CfgParser, e: CfgEvent): string

  ## Retrieves the first/next event. This controls the parser.
  proc next*(c: var CfgParser): CfgEvent

  ## Creates a new configuration table. Useful when wanting to create a configuration file.
  proc newConfig*(): Config

  ## Loads the specified configuration from stream into a new Config instance. `filename` parameter is only used for nicer error messages.
  proc loadConfig*(stream: Stream, filename: string = "[stream]"): Config

  ## Loads the specified configuration file into a new Config instance.
  proc loadConfig*(filename: string): Config

  ## Writes the contents of the table to the specified stream.
  proc writeConfig*(dict: Config, stream: Stream)

  ## Writes the contents of the table to the specified configuration file.
  proc writeConfig*(dict: Config, filename: string)

  ## Gets the key value of the specified Section. Returns the specified default value if the specified key does not exist.
  proc getSectionValue*(dict: Config, section, key: string, defaultVal = ""): string

  ## Sets the Key value of the specified Section.
  proc setSectionKey*(dict: var Config, section, key, value: string)

  ## Deletes the specified section and all of its sub keys.
  proc delSection*(dict: var Config, section: string)

  ## Deletes the key of the specified section.
  proc delSectionKey*(dict: var Config, section, key: string)

  ## Iterates through the sections in the `dict`.
  iterator sections*(dict: Config): lent string
