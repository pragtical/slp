import "core:time/timezone"

// Use `import "core:time/timezone"` for timezone support. The module provides `datetime_to_str`, `datetime_to_tz`, `datetime_to_utc` and `dst`.
package timezone
  // Convert datetime to string. The allocator determines the lifetime of the returned storage.
  datetime_to_str :: proc(dt: datetime.DateTime, allocator := context.allocator) -> string

  // Converts a datetime on one timezone to another timezone
  datetime_to_tz :: proc(dt: datetime.DateTime, tz: ^datetime.TZ_Region) -> (out: datetime.DateTime, success: bool)
  // Convert datetime to UTC.
  datetime_to_utc :: proc(dt: datetime.DateTime) -> (out: datetime.DateTime, success: bool)

  // Checks DST for a given date.
  dst :: proc(dt: datetime.DateTime) -> (is_dst: bool, success: bool)

  // Checks DST for a given date.
  dst_unsafe :: proc(dt: datetime.DateTime) -> bool
  // Generate rrule from tzi for `time.timezone`. Usage: `timezone.generate_rrule_from_tzi(tzi, abbrevs, allocator)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/timezone/tz_windows.odin#L202)
  generate_rrule_from_tzi :: proc(tzi: ^REG_TZI_FORMAT, abbrevs: TZ_Abbrev, allocator := context.allocator) -> (rrule: datetime.TZ_RRule, ok: bool)
  // Convert iana to windows tz. The allocator determines the lifetime of the returned storage.
  iana_to_windows_tz :: proc(iana_name: string, allocator := context.allocator) -> (name: string, success: bool)
  // Load tzif file for `time.timezone`. When `tzif_err != nil`, returns `nil, false`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/timezone/tz_os.odin#L6)
  load_tzif_file :: proc(filename: string, region_name: string, allocator := context.allocator) -> (out: ^datetime.TZ_Region, ok: bool)
  // Local tz name for `time.timezone`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/timezone/tz_uefi.odin#L20)
  local_tz_name :: proc(allocator := context.allocator) -> (name: string, success: bool)
  // Consume POSIX rrule from the `time.timezone` input. Check `ok` before reading the other returned values.
  parse_posix_rrule :: proc(str: string) -> (out: datetime.TZ_Transition_Date, idx: int, ok: bool)
  // Consume POSIX tz from the `time.timezone` input. Check `ok` before reading the other returned values.
  parse_posix_tz :: proc(posix_tz: string, allocator := context.allocator) -> (out: datetime.TZ_RRule, ok: bool)
  // Consume tzif from the `time.timezone` input. Check `ok` before reading the other returned values.
  parse_tzif :: proc(_buffer: []u8, region_name: string, allocator := context.allocator) -> (out: ^datetime.TZ_Region, ok: bool)
  // Region destroy for `time.timezone`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/timezone/tzdate.odin#L22)
  region_destroy :: proc(region: ^datetime.TZ_Region, allocator := context.allocator)
  // Returns `_region_load(reg, allocator)`.
  region_load :: proc(reg: string, allocator := context.allocator) -> (out_reg: ^datetime.TZ_Region, ok: bool)
  // Returns `parse_tzif(buffer, reg, allocator)`.
  region_load_from_buffer :: proc(buffer: []u8, reg: string, allocator := context.allocator) -> (out_reg: ^datetime.TZ_Region, ok: bool)
  // Returns `load_tzif_file(file_path, reg, allocator)`.
  region_load_from_file :: proc(file_path, reg: string, allocator := context.allocator) -> (out_reg: ^datetime.TZ_Region, ok: bool)
  // Rrule destroy for `time.timezone`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/time/timezone/tzdate.odin#L17)
  rrule_destroy :: proc(rrule: datetime.TZ_RRule, allocator := context.allocator)

  // Gets the timezone abbreviation/shortname for a given date. (ex: "PDT")
  shortname :: proc(dt: datetime.DateTime) -> (name: string, success: bool)

  // Gets the timezone abbreviation/shortname for a given date. (ex: "PDT")
  shortname_unsafe :: proc(dt: datetime.DateTime) -> string
