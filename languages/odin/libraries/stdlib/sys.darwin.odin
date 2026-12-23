import "core:sys/darwin"

// Use `import "core:sys/darwin"` for darwin support. The module provides `VM_GET_FLAGS_ALIAS`, `mach_vm_trunc_page`, `sys_chmod` and `sys_lseek`.
package darwin
  // Vm get flags alias for `sys.darwin`. Usage: `darwin.VM_GET_FLAGS_ALIAS(flags)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/darwin/mach_darwin.odin#L759)
  VM_GET_FLAGS_ALIAS :: proc(flags: VM_Flags) -> c.int
  // Returns `v & ~vm_page_mask`.
  mach_vm_trunc_page :: proc(v: u64) -> u64
  // Low-level chmod operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_chmod :: proc(path: string, mode: Permission) -> bool
  // Low-level lseek operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_lseek :: proc(fd: c.int, offset: i64, whence: Offset_From) -> i64
  // Low-level lstat operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_lstat :: proc(path: string, status: ^stat) -> bool
  // Low-level mkdir operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_mkdir :: proc(path: string, mode: Permission) -> bool
  // Low-level mkdir at operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_mkdir_at :: proc(fd: c.int, path: string, mode: Permission) -> bool
  // Low-level open operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_open :: proc(path: string, oflag: Open_Flags, mode: Permission) -> (c.int, bool)
  // Low-level rename operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_rename :: proc(path: string, new_path: string) -> bool
  // Low-level rename at operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_rename_at :: proc(fd: c.int, path: string, to_fd: c.int, new_path: string) -> bool
  // Low-level rmdir operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_rmdir :: proc(path: string, mode: Permission) -> bool
  // Low-level shm open operation in `sys.darwin`. Check the target platform’s sys conventions before interpreting the result.
  sys_shm_open :: proc(name: string, oflag: Open_Flags, mode: Permission) -> (c.int, bool)

  // this package uses the sys prefix for the proc names to indicate that these aren't native syscalls but directly call such
  sys_write_string :: proc(fd: c.int, message: string) -> bool
  // Returns `uintptr(number) + uintptr(0x2000000)`.
  unix_offset_syscall :: proc(number: System_Call_Number) -> uintptr
