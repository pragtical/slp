import "core:rexcode/ir"


// `core:rexcode/ir` is to the intermediate representations (WASM, SPIR-V, LLVM bitcode, and the LLVM dialects AIR / DXIL) what `core:rexcode/isa` is to the machine ISAs: the **shared core** every concrete IR package builds on. It holds the parts that are the same for every IR, and defines the contract each IR package follows. It implements **no specific IR** — the concrete packages (`core:rexcode/ir/wasm`, `.../spirv`, `.../llvm`, …) are added separately.
package rexcode_ir
  // Append the unsigned value to the string builder in decimal notation.
  print_decimal :: proc(sb: ^strings.Builder, value: u32)
  // Append the hexadecimal representation of the value using the supplied print options.
  print_hex :: proc(sb: ^strings.Builder, value: u64, options: ^Print_Options)
  // Write the hexadecimal digits to the builder without the prefix added by `print_hex`.
  print_hex_digits :: proc(sb: ^strings.Builder, value: u64, options: ^Print_Options)
  // Return the printable name for the supplied token kind.
  token_kind_to_string :: proc(k: Token_Kind) -> string
