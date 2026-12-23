import "core:rexcode/isa/rsp/tablegen/generated"

// Use `import "core:rexcode/isa/rsp/tablegen/generated"` for generated support. The module provides `main` and `w`.
package rexcode_rsp_generated
  // Entry point for the `rexcode.isa.rsp.tablegen.generated` example. Run the package directly to exercise the sample.
  main :: proc()
  // W for `rexcode.isa.rsp.tablegen.generated`. Usage: `rexcode_rsp_generated.w(file, data)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/rexcode/isa/rsp/tablegen/generated/writer.odin#L17)
  w :: proc(file: string, data: []u8)
