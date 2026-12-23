import "core:sys/wasm/wasi"

// Use `import "core:sys/wasm/wasi"` for wasi support. The module provides `args_sizes_get` and `environ_sizes_get`.
package sys_wasi

  // Return command-line argument data sizes. @return Returns the number of arguments and the size of the argument string data, or an error.
  args_sizes_get :: proc() -> (num_args, size_of_args: size_t, err: errno_t)

  // Return environment variable data sizes. @return Returns the number of environment variable arguments and the size of the environment variable data.
  environ_sizes_get :: proc() -> (num_envs, size_of_envs: size_t, err: errno_t)
