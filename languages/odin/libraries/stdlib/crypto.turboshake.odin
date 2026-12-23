import "core:crypto/turboshake"

// Use `import "core:crypto/turboshake"` for turboshake support. The module provides `clone`, `init_128`, `init_256` and `read`.
package turboshake

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^Context)

  // init_128 initializes a Context for TurboSHAKE128. Uses the default domain separation byte of 0x1f, unless one is supplied.
  init_128 :: proc(ctx: ^Context, d: byte = _sha3.DS_TURBOSHAKE_DEFAULT)

  // init_256 initializes a Context for TurboSHAKE256. Uses the default domain separation byte of 0x1f, unless one is supplied.
  init_256 :: proc(ctx: ^Context, d: byte = _sha3.DS_TURBOSHAKE_DEFAULT)

  // read reads output from the TurboSHAKE instance. There is no practical upper limit to the amount of data that can be read from TurboSHAKE. After read has been called one or more times, further calls to write will panic.
  read :: proc(ctx: ^Context, dst: []byte)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // write writes more data into the TurboSHAKE instance. This MUST not be called after any reads have been done, and attempts to do so will panic.
  write :: proc(ctx: ^Context, data: []byte)
