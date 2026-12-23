import "core:sys/uefi"

// Use `import "core:sys/uefi"` for uefi support. The module provides `status_string`, `ucs2_to_utf8` and `utf8_to_ucs2`.
package sys_uefi
  // Status string for `sys.uefi`. Usage: `sys_uefi.status_string(status)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/uefi/common.odin#L98)
  status_string :: proc(status: EFI_STATUS) -> string
  // Convert ucs2 to UTF8. Check the success flag before using the converted value.
  ucs2_to_utf8 :: proc(dst: []u8, src: []CHAR16) -> (s: string, ok: bool)
  // Convert UTF8 to ucs2. Check the success flag before using the converted value.
  utf8_to_ucs2 :: proc(dst: []CHAR16, src: string) -> (n: int, ok: bool)
