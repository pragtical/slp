import "core:text/regex/virtual_machine"


// A threaded virtual machine for interpreting regular expressions. Based on the designs described by Russ Cox and attributed to both Ken Thompson and Rob Pike.
package regex_vm
  // Add thread for `text.regex.virtual_machine`. Updates `vm.top_thread`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/virtual_machine/virtual_machine.odin#L142)
  add_thread :: proc(vm: ^Machine, saved: ^[2 * common.MAX_CAPTURE_GROUPS]int, pc: int)
  // Create for `text.regex.virtual_machine`. Requires `sizing > 0`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/virtual_machine/virtual_machine.odin#L653)
  create :: proc(code: Program, str: string, allocator := context.allocator) -> (vm: Machine)
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid. The allocator determines the lifetime of the returned storage.
  destroy :: proc(vm: Machine, allocator := context.allocator)
  // Iterate opcodes for `text.regex.virtual_machine`. Usage: `regex_vm.iterate_opcodes(iter)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/virtual_machine/util.odin#L16)
  iterate_opcodes :: proc(iter: ^Opcode_Iterator) -> (opcode: Opcode, pc: int, ok: bool)
  // Opcode count for `text.regex.virtual_machine`. Usage: `regex_vm.opcode_count(code)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/text/regex/virtual_machine/virtual_machine.odin#L645)
  opcode_count :: proc(code: Program) -> (opcodes: int)
  // Convert opcode to name.
  opcode_to_name :: proc(opcode: Opcode) -> (str: string)
  // Run for `text.regex.virtual_machine`. Check `ok` before reading the other returned values.
  run :: proc(vm: ^Machine, $UNICODE_MODE: bool) -> (saved: ^[2 * common.MAX_CAPTURE_GROUPS]int, ok: bool)
