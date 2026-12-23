import "core:crypto/shake"

// Use `import "core:crypto/shake"` for shake support. The module provides `clone`, `init_128`, `init_256` and `init_cshake_128`.
package shake

  // clone clones the Context other into ctx.
  clone :: proc(ctx, other: ^Context)

  // init_128 initializes a Context for SHAKE128.
  init_128 :: proc(ctx: ^Context)

  // init_256 initializes a Context for SHAKE256.
  init_256 :: proc(ctx: ^Context)

  // init_cshake_128 initializes a Context for cSHAKE128.
  init_cshake_128 :: proc(ctx: ^Context, domain_sep: []byte)

  // init_cshake_256 initializes a Context for cSHAKE256.
  init_cshake_256 :: proc(ctx: ^Context, domain_sep: []byte)

  // read reads output from the SHAKE instance. There is no practical upper limit to the amount of data that can be read from SHAKE. After read has been called one or more times, further calls to write will panic.
  read :: proc(ctx: ^Context, dst: []byte)

  // reset sanitizes the Context. The Context must be re-initialized to be used again.
  reset :: proc(ctx: ^Context)

  // write writes more data into the SHAKE instance. This MUST not be called after any reads have been done, and attempts to do so will panic.
  write :: proc(ctx: ^Context, data: []byte)
