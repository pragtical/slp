import "core:sys/windows"

// Use `import "core:sys/windows"` for windows support. The module provides `FILETIME_as_unix_nanoseconds`, `HandlerRoutine`, `NEXTRAWINPUTBLOCK` and `PPS_POST_PROCESS_INIT_ROUTINE`.
package sys_windows
  // Filetime as unix nanoseconds for `sys.windows`. Usage: `sys_windows.FILETIME_as_unix_nanoseconds(ft)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/types.odin#L3196)
  FILETIME_as_unix_nanoseconds :: proc(ft: FILETIME) -> i64
  // Handler routine for `sys.windows`. Usage: `sys_windows.HandlerRoutine(dwCtrlType)`.
  HandlerRoutine :: proc(dwCtrlType: DWORD) -> BOOL
  // Nextrawinputblock for `sys.windows`. Delegates to `cast(^RAWINPUT)RAWINPUT_ALIGN(uintptr(ptr) + uintptr(ptr.header.dwSize))`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/user32.odin#L458)
  NEXTRAWINPUTBLOCK :: proc(ptr: ^RAWINPUT) -> ^RAWINPUT
  // Pps post process init routine for `sys.windows`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/ntdll.odin#L239)
  PPS_POST_PROCESS_INIT_ROUTINE :: proc()
  // Returns `(x + size_of(uintptr) - 1) & ~uintptr(size_of(uintptr) - 1)`.
  RAWINPUT_ALIGN :: proc(x: uintptr) -> uintptr
  // Add del from group for `sys.windows`. Usage: `sys_windows.add_del_from_group(sid, group)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/util.odin#L589)
  add_del_from_group :: proc(sid: ^SID, group: string) -> (ok: NET_API_STATUS)
  // Add user for `sys.windows`. When `res != .Success`, returns `false`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/util.odin#L665)
  add_user :: proc(servername: string, username: string, password: string) -> (ok: bool)
  // Add user profile for `sys.windows`. When `len(username_w) == 0`, returns `false, ""`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/util.odin#L605)
  add_user_profile :: proc(username: string) -> (ok: bool, profile_path: string)
  // Convert add user to group. Check the success flag before using the converted value.
  add_user_to_group :: proc(sid: ^SID, group: string) -> (ok: NET_API_STATUS)
  // Allowed username for `sys.windows`. When `chars == ""`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/util.odin#L385)
  allowed_username :: proc(username: string) -> bool
  // Delete user for `sys.windows`. When `len(server) == 0`, returns `false`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/util.odin#L694)
  delete_user :: proc(servername: string, username: string) -> (ok: bool)
  // Delete user profile for `sys.windows`. When `ok == false`, returns `false`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/util.odin#L643)
  delete_user_profile :: proc(username: string) -> (ok: bool)
  // Ensure winsock initialized for `sys.windows`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/util.odin#L793)
  ensure_winsock_initialized :: proc()
  // Read computer name and account sid for `sys_windows`.
  get_computer_name_and_account_sid :: proc(username: string) -> (computer_name: string, sid := SID
  // Read sid for `sys_windows`. Check `ok` before reading the other returned values.
  get_sid :: proc(username: string, sid: ^SID) -> (ok: bool)

  // Used by vendor:OpenGL https://www.khronos.org/opengl/wiki/Load_OpenGL_Functions#Windows
  gl_set_proc_address :: proc(p: rawptr, name: cstring)
  // Run as user for `sys.windows`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/windows/util.odin#L728)
  run_as_user :: proc(username, password, application, commandline: string, pi: ^PROCESS_INFORMATION, wait := true) -> (ok: bool)

  // Converts a UTF-16 string into a regular UTF-8 `string` and allocates the result. If the input is null-terminated, only the part of the input string leading up to it will be converted.
  utf16_to_utf8_alloc :: proc(s: []u16, allocator := context.temp_allocator) -> (res: string, err: runtime.Allocator_Error)

  // Converts a UTF-16 string into a regular UTF-8 `string`, using `buf` as its backing. If the input is null-terminated, only the part of the input string leading up to it will be converted.
  utf16_to_utf8_buf :: proc(buf: []u8, s: []u16) -> (res: string)
  // Convert UTF8 to UTF16 alloc. The allocator determines the lifetime of the returned storage.
  utf8_to_utf16_alloc :: proc(s: string, allocator := context.temp_allocator) -> []u16
  // Convert UTF8 to UTF16 buffer.
  utf8_to_utf16_buf :: proc(buf: []u16, s: string) -> []u16
  // Convert UTF8 to wstring alloc. The allocator determines the lifetime of the returned storage.
  utf8_to_wstring_alloc :: proc(s: string, allocator := context.temp_allocator) -> wstring
  // Convert UTF8 to wstring buffer.
  utf8_to_wstring_buf :: proc(buf: []u16, s: string) -> wstring

  // Converts a UTF-16 `wstring` into a regular UTF-8 `string` and allocates the result. The procedure can either assume a null-terminated input string, or convert a fixed number of characters.
  wstring_to_utf8_alloc :: proc(s: wstring, N := -1, allocator := context.temp_allocator) -> (res: string, err: runtime.Allocator_Error)

  // Converts a UTF-16 `wstring` into a regular UTF-8 `string`, using `buf` as its backing buffer. The procedure can either assume a null-terminated input string, or convert a fixed number of characters.
  wstring_to_utf8_buf :: proc(buf: []u8, s: wstring, N := -1) -> (res: string)
