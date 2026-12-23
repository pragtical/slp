import std/parsejson

## This module implements a json parser. It is used and exported by the `json` standard library module, but can also be used in its own right.
module parsejson

  ## closes the parser `my` and its associated input stream.
  proc close*(my: var JsonParser)

  ## returns the character data for the events: `jsonInt`, `jsonFloat`, `jsonString`
  proc str*(my: JsonParser): string

  ## returns the number for the event: `jsonInt`
  proc getInt*(my: JsonParser): BiggestInt

  ## returns the number for the event: `jsonFloat`
  proc getFloat*(my: JsonParser): float

  ## returns the current event type for the JSON parser
  proc kind*(my: JsonParser): JsonEventKind

  ## get the current column the parser has arrived at.
  proc getColumn*(my: JsonParser): int

  ## get the current line the parser has arrived at.
  proc getLine*(my: JsonParser): int

  ## get the filename of the file that the parser processes.
  proc getFilename*(my: JsonParser): string

  ## returns a helpful error message for the event `jsonError`
  proc errorMsg*(my: JsonParser): string

  ## returns an error message "`e` expected" in the same format as the other error messages
  proc errorMsgExpected*(my: JsonParser, e: string): string
  ## Decode the hexadecimal digits of a JSON Unicode escape. Supplementary code points require a pair of surrogates.
  proc parseEscapedUTF16*(buf: cstring, pos: var int): int
  ## Advance the JSON lexer and return the category of the token it recognized.
  proc getTok*(my: var JsonParser): TokKind

  ## retrieves the first/next event. This controls the parser.
  proc next*(my: var JsonParser)

  ## raises an `EJsonParsingError` exception.
  proc raiseParseErr*(p: JsonParser, msg: string)
  ## Consume a token of the required kind, reporting a parse error on mismatch.
  proc eat*(p: var JsonParser, tok: TokKind)
