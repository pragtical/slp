import "core:text/regex/parser"


// A `Pratt` parser (a.k.a. Top-Down Operator Precedence parser) for parsing tokenized regular expression patterns.
package regex_parser
  // Advance for `text.regex.parser`. Updates `p.cur_token`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/parser/parser.odin#L176)
  advance :: proc(p: ^Parser) -> Error
  // Expect for `text.regex.parser`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/parser/parser.odin#L184)
  expect :: proc(p: ^Parser, kind: Token_Kind) -> (err: Error)
  // Left binding power for `text.regex.parser`. Usage: `regex_parser.left_binding_power(kind)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/parser/parser.odin#L113)
  left_binding_power :: proc(kind: Token_Kind) -> int
  // Left denotation for `text.regex.parser`. Usage: `regex_parser.left_denotation(p, token, left)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/parser/parser.odin#L411)
  left_denotation :: proc(p: ^Parser, token: Token, left: Node) -> (result: Node, err: Error)
  // Null denotation for `text.regex.parser`. When `len(token.text) == 0`, returns `nil, nil`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/parser/parser.odin#L196)
  null_denotation :: proc(p: ^Parser, token: Token) -> (result: Node, err: Error)
  // Parse for `text.regex.parser`. Updates `p.cur_token` and `p.flags`. Inspect `err` before consuming the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/parser/parser.odin#L570)
  parse :: proc(str: string, flags: common.Flags) -> (result: Node, err: Error)
  // Consume expression from the `text.regex.parser` input. Check the parse error before using the result.
  parse_expression :: proc(p: ^Parser, rbp: int) -> (result: Node, err: Error)
  // Write node to the destination.
  write_node :: proc(w: io.Writer, node: Node)
