import "core:odin/parser"

// Use `import "core:odin/parser"` for parser support. The module provides `advance_token`, `allow_field_separator`, `allow_token` and `apply_state_directive`.
package odin_parser
  // Advance token for `odin.parser`. Updates `p.lead_comment`, `p.line_comment` and `p.prev_tok`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L407)
  advance_token :: proc(p: ^Parser) -> tokenizer.Token
  // Allow field separator for `odin.parser`. Usage: `odin_parser.allow_field_separator(p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L561)
  allow_field_separator :: proc(p: ^Parser) -> bool
  // Allow token for `odin.parser`. Usage: `odin_parser.allow_token(p, kind)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L466)
  allow_token :: proc(p: ^Parser, kind: tokenizer.Token_Kind) -> bool
  // Apply state directive for `odin.parser`. Updates `node.state_flags`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L1494)
  apply_state_directive :: proc(p: ^Parser, node: ^ast.Node, tag: tokenizer.Token, flag: ast.Node_State_Flag)
  // Check field flag prefixes for `odin.parser`. Usage: `odin_parser.check_field_flag_prefixes(p, name_count, allowed_flags, set_flags)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L2017)
  check_field_flag_prefixes :: proc(p: ^Parser, name_count: int, allowed_flags, set_flags: ast.Field_Flags) -> (flags: ast.Field_Flags)
  // Check file scope stmt for `odin.parser`. Usage: `odin_parser.check_file_scope_stmt(p, stmt, in_when)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L228)
  check_file_scope_stmt :: proc(p: ^Parser, stmt: ^ast.Stmt, in_when := false)
  // Check procedure name list for `odin.parser`. When `len(names) == 0`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L2075)
  check_procedure_name_list :: proc(p: ^Parser, names: []^ast.Expr) -> bool
  // Collect package for `odin.parser`. Updates `pkg.fullpath`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parse_files.odin#L11)
  collect_package :: proc(path: string) -> (pkg: ^ast.Package, success: bool)
  // Consume comment for `odin.parser`. Requires `tok.kind == .Comment`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L347)
  consume_comment :: proc(p: ^Parser) -> (tok: tokenizer.Token, end_line: int)
  // Consume comment group for `odin.parser`. Updates `comments.list`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L365)
  consume_comment_group :: proc(p: ^Parser, n: int) -> (comments: ^ast.Comment_Group, end_line: int)
  // Consume comment groups for `odin.parser`. Requires `p.curr_tok.kind != .Comment`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L386)
  consume_comment_groups :: proc(p: ^Parser, prev: tokenizer.Token)
  // Convert convert stmt to body.
  convert_stmt_to_body :: proc(p: ^Parser, stmt: ^ast.Stmt) -> ^ast.Stmt
  // Convert convert stmt to expr.
  convert_stmt_to_expr :: proc(p: ^Parser, stmt: ^ast.Stmt, kind: string) -> ^ast.Expr
  // Convert convert to ident list.
  convert_to_ident_list :: proc(p: ^Parser, list: []Expr_And_Flags, ignore_flags, allow_poly_names: bool) -> []^ast.Expr
  // Default error handler for `odin.parser`. Usage: `odin_parser.default_error_handler(pos, msg, args)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L77)
  default_error_handler :: proc(pos: tokenizer.Pos, msg: string, args: ..any)
  // Default parser for `odin.parser`. Usage: `odin_parser.default_parser(flags)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L119)
  default_parser :: proc(flags := Flags{.Optional_Semicolons}) -> Parser
  // Default warning handler for `odin.parser`. Usage: `odin_parser.default_warning_handler(pos, msg, args)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L72)
  default_warning_handler :: proc(pos: tokenizer.Pos, msg: string, args: ..any)
  // Empty selector expr for `odin.parser`. Updates `sel.expr`, `sel.field` and `sel.op`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L3500)
  empty_selector_expr :: proc(tok: tokenizer.Token, operand: ^ast.Expr) -> ^ast.Selector_Expr
  // End of line position for `odin.parser`. Updates `pos.column`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L474)
  end_of_line_pos :: proc(p: ^Parser, tok: tokenizer.Token) -> tokenizer.Pos
  // End position for `odin.parser`. Updates `pos.column`, `pos.line` and `pos.offset`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L99)
  end_pos :: proc(tok: tokenizer.Token) -> tokenizer.Pos
  // Error for `odin.parser`. Updates `p.error_count`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L90)
  error :: proc(p: ^Parser, pos: tokenizer.Pos, msg: string, args: ..any)
  // Expect block close for `odin.parser`. Updates `p.block_close_error`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L805)
  expect_block_close :: proc(p: ^Parser) -> tokenizer.Token
  // Returns `expect_closing_token_of_field_list(p, .Close_Brace, "field list")`.
  expect_closing_brace_of_field_list :: proc(p: ^Parser) -> tokenizer.Token
  // Expect closing parentheses of field list for `odin.parser`. Usage: `odin_parser.expect_closing_parentheses_of_field_list(p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L535)
  expect_closing_parentheses_of_field_list :: proc(p: ^Parser) -> tokenizer.Token
  // Expect closing token of field list for `odin.parser`. Usage: `odin_parser.expect_closing_token_of_field_list(p, closing_kind, msg)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L508)
  expect_closing_token_of_field_list :: proc(p: ^Parser, closing_kind: tokenizer.Token_Kind, msg: string) -> tokenizer.Token
  // Expect operator for `odin.parser`. Usage: `odin_parser.expect_operator(p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L451)
  expect_operator :: proc(p: ^Parser) -> tokenizer.Token
  // Expect semicolon for `odin.parser`. When `p.curr_tok.kind == .EOF`, returns `true`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L697)
  expect_semicolon :: proc(p: ^Parser, node: ^ast.Node) -> bool
  // Expect semicolon newline error for `odin.parser`. Usage: `odin_parser.expect_semicolon_newline_error(p, token, s)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L678)
  expect_semicolon_newline_error :: proc(p: ^Parser, token: tokenizer.Token, s: ^ast.Node)
  // Expect token for `odin.parser`. Usage: `odin_parser.expect_token(p, kind)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L429)
  expect_token :: proc(p: ^Parser, kind: tokenizer.Token_Kind) -> tokenizer.Token
  // Expect token after for `odin.parser`. Usage: `odin_parser.expect_token_after(p, kind, msg)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L440)
  expect_token_after :: proc(p: ^Parser, kind: tokenizer.Token_Kind, msg: string) -> tokenizer.Token
  // Convert fix advance to next stmt.
  fix_advance_to_next_stmt :: proc(p: ^Parser)
  // Read build arch from string for `odin_parser`.
  get_build_arch_from_string :: proc(str: string) -> runtime.Odin_Arch_Type
  // Read build OS from string for `odin_parser`.
  get_build_os_from_string :: proc(str: string) -> (found_os: runtime.Odin_OS_Type, found_subtarget: runtime.Odin_Platform_Subtarget_Type)
  // Test whether the input is blank ident node under the rules of `odin.parser`.
  is_blank_ident_node :: proc(node: ^ast.Node) -> bool
  // Test whether the input is blank ident string under the rules of `odin.parser`. Returns `str == "_"`.
  is_blank_ident_string :: proc(str: string) -> bool
  // Test whether the input is blank ident token under the rules of `odin.parser`.
  is_blank_ident_token :: proc(tok: tokenizer.Token) -> bool
  // Test whether the input is decl on later line under the rules of `odin.parser`.
  is_decl_on_later_line :: proc(p: ^Parser) -> bool
  // Test whether the input is expr generic under the rules of `odin.parser`.
  is_expr_generic :: proc(expr : ^ast.Expr) -> bool
  // Test whether the input is field list generic under the rules of `odin.parser`.
  is_field_list_generic :: proc(field_list : ^ast.Field_List, check_names : bool) -> bool
  // Test whether the input is literal missing open brace under the rules of `odin.parser`.
  is_literal_missing_open_brace :: proc(p: ^Parser, type: ^ast.Expr) -> bool
  // Test whether the input is literal type under the rules of `odin.parser`.
  is_literal_type :: proc(expr: ^ast.Expr) -> bool
  // Test whether the input is non inserted semicolon under the rules of `odin.parser`.
  is_non_inserted_semicolon :: proc(tok: tokenizer.Token) -> bool
  // Test whether the input is package name reserved under the rules of `odin.parser`.
  is_package_name_reserved :: proc(name: string) -> bool
  // Test whether the input is semicolon optional for node under the rules of `odin.parser`.
  is_semicolon_optional_for_node :: proc(p: ^Parser, node: ^ast.Node) -> bool
  // Test whether the input is token field prefix under the rules of `odin.parser`.
  is_token_field_prefix :: proc(p: ^Parser) -> ast.Field_Flag
  // Test whether the input is top level decl in proc under the rules of `odin.parser`.
  is_top_level_decl_in_proc :: proc(p: ^Parser) -> bool
  // Test whether the input is unclosed list end under the rules of `odin.parser`.
  is_unclosed_list_end :: proc(p: ^Parser, closing_kind: tokenizer.Token_Kind) -> bool
  // Match build tags for `odin.parser`. Usage: `odin_parser.match_build_tags(file_tags, target)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/file_tags.odin#L257)
  match_build_tags :: proc(file_tags: File_Tags, target: Build_Target) -> bool
  // New AST field for `odin.parser`. Updates `field.default_value`, `field.names` and `field.type`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L1882)
  new_ast_field :: proc(names: []^ast.Expr, type: ^ast.Expr, default_value: ^ast.Expr) -> ^ast.Field
  // New blank ident for `odin.parser`. Updates `i.name` and `tok.pos`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L753)
  new_blank_ident :: proc(p: ^Parser, pos: tokenizer.Pos) -> ^ast.Ident
  // Next token0 for `odin.parser`. Updates `p.curr_tok`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L338)
  next_token0 :: proc(p: ^Parser) -> bool
  // Parse asm ident from the current token stream. The result is represented by `^ast.Ident`.
  parse_asm_ident :: proc(p: ^Parser) -> ^ast.Ident
  // Parse asm instruction from the current token stream. The result is represented by `^ast.Stmt`.
  parse_asm_instruction :: proc(p: ^Parser) -> ^ast.Stmt
  // Parse asm operand from the current token stream. The result is represented by `^ast.Expr`.
  parse_asm_operand :: proc(p: ^Parser, allow_memory_operand: bool) -> ^ast.Expr
  // Parse asm operands from the current token stream. The parser advances as it consumes the construct.
  parse_asm_operands :: proc(p: ^Parser) -> []^ast.Expr
  // Parse asm register from the current token stream. The result is represented by `^ast.Asm_Register`.
  parse_asm_register :: proc(p: ^Parser) -> ^ast.Asm_Register
  // Parse asm signature from the current token stream. The result is represented by `^ast.Proc_Type`.
  parse_asm_signature :: proc(p: ^Parser, asm_token: tokenizer.Token) -> ^ast.Proc_Type
  // Parse asm spec from the current token stream. The result is represented by `^ast.Asm_Spec`.
  parse_asm_spec :: proc(p: ^Parser) -> ^ast.Asm_Spec
  // Parse asm template from the current token stream. The result is represented by `^ast.Expr`.
  parse_asm_template :: proc(p: ^Parser) -> ^ast.Expr
  // Parse atom expr from the current token stream. The parser advances as it consumes the construct.
  parse_atom_expr :: proc(p: ^Parser, value: ^ast.Expr, lhs: bool) -> (operand: ^ast.Expr)
  // Parse attribute from the current token stream. The result is represented by `^ast.Stmt`.
  parse_attribute :: proc(p: ^Parser, tok: tokenizer.Token, open_kind, close_kind: tokenizer.Token_Kind, docs: ^ast.Comment_Group) -> ^ast.Stmt
  // Parse binary expr from the current token stream. The result is represented by `^ast.Expr`.
  parse_binary_expr :: proc(p: ^Parser, lhs: bool, prec_in: int) -> ^ast.Expr
  // Parse block stmt from the current token stream. The result is represented by `^ast.Stmt`.
  parse_block_stmt :: proc(p: ^Parser, is_when: bool, header := tokenizer.Pos{}) -> ^ast.Stmt
  // Parse body from the current token stream. The result is represented by `^ast.Block_Stmt`.
  parse_body :: proc(p: ^Parser, header := tokenizer.Pos{}) -> ^ast.Block_Stmt
  // Parse call expr from the current token stream. The result is represented by `^ast.Expr`.
  parse_call_expr :: proc(p: ^Parser, operand: ^ast.Expr) -> ^ast.Expr
  // Parse case clause from the current token stream. The result is represented by `^ast.Case_Clause`.
  parse_case_clause :: proc(p: ^Parser, is_type_switch: bool) -> ^ast.Case_Clause
  // Parse control statement semicolon separator from the current token stream. The parser advances as it consumes the construct.
  parse_control_statement_semicolon_separator :: proc(p: ^Parser) -> bool
  // Parse elem list from the current token stream. The parser advances as it consumes the construct.
  parse_elem_list :: proc(p: ^Parser) -> []^ast.Expr
  // Parse expr from the current token stream. The result is represented by `^ast.Expr`.
  parse_expr :: proc(p: ^Parser, lhs: bool) -> ^ast.Expr
  // Parse expr list from the current token stream. The parser advances as it consumes the construct.
  parse_expr_list :: proc(p: ^Parser, lhs: bool) -> ([]^ast.Expr)
  // Parse field list from the current token stream. The parser advances as it consumes the construct.
  parse_field_list :: proc(p: ^Parser, follow: tokenizer.Token_Kind, allowed_flags: ast.Field_Flags) -> (field_list: ^ast.Field_List, total_name_count: int)
  // Parse field prefixes from the current token stream. The parser advances as it consumes the construct.
  parse_field_prefixes :: proc(p: ^Parser) -> (flags: ast.Field_Flags)
  // Parse file from the current token stream. The parser advances as it consumes the construct.
  parse_file :: proc(p: ^Parser, file: ^ast.File) -> bool
  // Parse file tags from the current token stream. The parser advances as it consumes the construct. The allocator determines the lifetime of the returned storage.
  parse_file_tags :: proc(file: ast.File, allocator := context.allocator) -> (tags: File_Tags)
  // Parse for stmt from the current token stream. The result is represented by `^ast.Stmt`.
  parse_for_stmt :: proc(p: ^Parser) -> ^ast.Stmt
  // Parse foreign block from the current token stream. The result is represented by `^ast.Foreign_Block_Decl`.
  parse_foreign_block :: proc(p: ^Parser, tok: tokenizer.Token) -> ^ast.Foreign_Block_Decl
  // Parse foreign block decl from the current token stream. The result is represented by `^ast.Stmt`.
  parse_foreign_block_decl :: proc(p: ^Parser) -> ^ast.Stmt
  // Parse foreign decl from the current token stream. The result is represented by `^ast.Decl`.
  parse_foreign_decl :: proc(p: ^Parser) -> ^ast.Decl
  // Parse ident from the current token stream. The result is represented by `^ast.Ident`.
  parse_ident :: proc(p: ^Parser) -> ^ast.Ident
  // Parse ident list from the current token stream. The parser advances as it consumes the construct.
  parse_ident_list :: proc(p: ^Parser, allow_poly_names: bool) -> []^ast.Expr
  // Parse if stmt from the current token stream. The result is represented by `^ast.If_Stmt`.
  parse_if_stmt :: proc(p: ^Parser) -> ^ast.If_Stmt
  // Parse import decl from the current token stream. The result is represented by `^ast.Import_Decl`.
  parse_import_decl :: proc(p: ^Parser, kind := Import_Decl_Kind.Standard) -> ^ast.Import_Decl
  // Parse inlining or tailing operand from the current token stream. The result is represented by `^ast.Expr`.
  parse_inlining_or_tailing_operand :: proc(p: ^Parser, lhs: bool, tok: tokenizer.Token) -> ^ast.Expr
  // Parse lhs expr list from the current token stream. The parser advances as it consumes the construct.
  parse_lhs_expr_list :: proc(p: ^Parser) -> []^ast.Expr
  // Parse literal value from the current token stream. The result is represented by `^ast.Comp_Lit`.
  parse_literal_value :: proc(p: ^Parser, type: ^ast.Expr) -> ^ast.Comp_Lit
  // Parse operand from the current token stream. The result is represented by `^ast.Expr`.
  parse_operand :: proc(p: ^Parser, lhs: bool) -> ^ast.Expr
  // Parse package from the current token stream. The parser advances as it consumes the construct.
  parse_package :: proc(pkg: ^ast.Package, p: ^Parser = nil) -> bool
  // Parse package from path from the current token stream. The parser advances as it consumes the construct. Check `ok` before reading the other returned values.
  parse_package_from_path :: proc(path: string, p: ^Parser = nil) -> (pkg: ^ast.Package, ok: bool)
  // Parse proc tags from the current token stream. The parser advances as it consumes the construct.
  parse_proc_tags :: proc(p: ^Parser) -> (tags: ast.Proc_Tags)
  // Parse proc type from the current token stream. The result is represented by `^ast.Proc_Type`.
  parse_proc_type :: proc(p: ^Parser, tok: tokenizer.Token) -> ^ast.Proc_Type
  // Parse results from the current token stream. The parser advances as it consumes the construct.
  parse_results :: proc(p: ^Parser) -> (list: ^ast.Field_List, diverging: bool)
  // Parse rhs expr list from the current token stream. The parser advances as it consumes the construct.
  parse_rhs_expr_list :: proc(p: ^Parser) -> []^ast.Expr
  // Parse simple stmt from the current token stream. The result is represented by `^ast.Stmt`.
  parse_simple_stmt :: proc(p: ^Parser, flags: Stmt_Allow_Flags) -> ^ast.Stmt
  // Parse stmt from the current token stream. The result is represented by `^ast.Stmt`.
  parse_stmt :: proc(p: ^Parser) -> ^ast.Stmt
  // Parse stmt list from the current token stream. The parser advances as it consumes the construct.
  parse_stmt_list :: proc(p: ^Parser) -> []^ast.Stmt
  // Parse switch stmt from the current token stream. The result is represented by `^ast.Stmt`.
  parse_switch_stmt :: proc(p: ^Parser) -> ^ast.Stmt
  // Parse type from the current token stream. The result is represented by `^ast.Expr`.
  parse_type :: proc(p: ^Parser) -> ^ast.Expr
  // Parse type or ident from the current token stream. The result is represented by `^ast.Expr`.
  parse_type_or_ident :: proc(p: ^Parser) -> ^ast.Expr
  // Parse unary expr from the current token stream. The result is represented by `^ast.Expr`.
  parse_unary_expr :: proc(p: ^Parser, lhs: bool) -> ^ast.Expr
  // Parse unrolled for loop from the current token stream. The result is represented by `^ast.Stmt`.
  parse_unrolled_for_loop :: proc(p: ^Parser, unroll_tok: tokenizer.Token) -> ^ast.Stmt
  // Parse value from the current token stream. The result is represented by `^ast.Expr`.
  parse_value :: proc(p: ^Parser) -> ^ast.Expr
  // Parse value decl from the current token stream. The result is represented by `^ast.Decl`.
  parse_value_decl :: proc(p: ^Parser, names: []^ast.Expr, docs: ^ast.Comment_Group) -> ^ast.Decl
  // Parse var type from the current token stream. The result is represented by `^ast.Expr`.
  parse_var_type :: proc(p: ^Parser, flags: ast.Field_Flags) -> ^ast.Expr
  // Parse when stmt from the current token stream. The result is represented by `^ast.When_Stmt`.
  parse_when_stmt :: proc(p: ^Parser) -> ^ast.When_Stmt
  // Peek token for `odin.parser`. Updates `p.peeking`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L293)
  peek_token :: proc(p: ^Parser, lookahead := 0) -> (tok: tokenizer.Token)
  // Peek token kind for `odin.parser`. Updates `p.peeking`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L275)
  peek_token_kind :: proc(p: ^Parser, kind: tokenizer.Token_Kind, lookahead := 0) -> (ok: bool)
  // Skip possible newline for `odin.parser`. Usage: `odin_parser.skip_possible_newline(p)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L309)
  skip_possible_newline :: proc(p: ^Parser) -> bool
  // Skip possible newline for literal for `odin.parser`. When `.Optional_Semicolons not_in p.flags`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L317)
  skip_possible_newline_for_literal :: proc(p: ^Parser) -> bool
  // Convert string to calling convention.
  string_to_calling_convention :: proc(s: string) -> ast.Proc_Calling_Convention
  // Token precedence for `odin.parser`. When `!p.allow_range`, returns `0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L1767)
  token_precedence :: proc(p: ^Parser, kind: tokenizer.Token_Kind) -> int
  // Warn for `odin.parser`. Usage: `odin_parser.warn(p, pos, msg, args)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/odin/parser/parser.odin#L83)
  warn :: proc(p: ^Parser, pos: tokenizer.Pos, msg: string, args: ..any)
