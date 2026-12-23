import "core:crypto/tuplehash"

// Use `import "core:crypto/tuplehash"` for tuplehash support. The module provides `clone`, `final`, `init_128` and `init_256`.
package tuplehash

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^Context)

  // final finalizes the Context, writes the digest to hash, and calls reset on the Context.
  final :: proc(ctx: ^Context, hash: []byte, finalize_clone: bool = false)

  // init_128 initializes a Context for TupleHash128 or TupleHashXOF128.
  init_128 :: proc(ctx: ^Context, domain_sep: []byte)

  // init_256 initializes a Context for TupleHash256 or TupleHashXOF256.
  init_256 :: proc(ctx: ^Context, domain_sep: []byte)

  // read reads output from the TupleHashXOF instance. There is no practical upper limit to the amount of data that can be read from TupleHashXOF. After read has been called one or more times, further calls to write_element will panic.
  read :: proc(ctx: ^Context, dst: []byte)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // write_element writes a tuple element into the TupleHash or TupleHashXOF instance. This MUST not be called after any reads have been done, and any attempts to do so will panic.
  write_element :: proc(ctx: ^Context, data: []byte)
