import "core:prof/spall"


// Profiling using the "`spall`" format.
package spall
  // Scoped event for `prof.spall`. [Source](https://github.com/odin-lang/Odin/blob/master/core/prof/spall/spall.odin#L166)
  SCOPED_EVENT :: proc(ctx: ^Context, buffer: ^Buffer, name: string, args: string = "", location := #caller_location) -> bool
  // Buffer create for `prof.spall`. Requires `len(data) >= 1024`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/prof/spall/spall.odin#L121)
  buffer_create :: proc(data: []byte, tid: u32 = 0, pid: u32 = 0) -> (buffer: Buffer, ok: bool)
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  buffer_destroy :: proc(ctx: ^Context, buffer: ^Buffer)
  // Push buffered output to the underlying destination before continuing.
  buffer_flush :: proc(ctx: ^Context, buffer: ^Buffer)
  // Context create with scale for `prof.spall`. Updates `ctx.fd`, `ctx.file` and `ctx.precise_time`. [Source](https://github.com/odin-lang/Odin/blob/master/core/prof/spall/spall.odin#L84)
  context_create_with_scale :: proc(filename: string, precise_time: bool, timestamp_scale: f64) -> (ctx: Context, ok: bool)
  // Context create with sleep for `prof.spall`. Usage: `spall.context_create_with_sleep(filename, sleep)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/prof/spall/spall.odin#L103)
  context_create_with_sleep :: proc(filename: string, sleep := 2 * time.Second) -> (ctx: Context, ok: bool)
  // Context destroy for `prof.spall`. Usage: `spall.context_destroy(ctx)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/prof/spall/spall.odin#L112)
  context_destroy :: proc(ctx: ^Context)
