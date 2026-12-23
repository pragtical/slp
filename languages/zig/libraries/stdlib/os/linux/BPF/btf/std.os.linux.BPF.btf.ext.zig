const std = @import("std");

/// Access `std.os.linux.BPF.btf.ext` after `const std = @import("std");`.
pub const ext = struct {

  /// The `std.os.linux.BPF.btf.ext.Header` struct in `std.os.linux.BPF.btf.ext`.
  pub const Header = struct {

    /// Field of `std.os.linux.BPF.btf.ext.Header` with type `u16`.
    magic: u16,

    /// Field of `std.os.linux.BPF.btf.ext.Header` with type `u8`.
    version: u8,

    /// Field of `std.os.linux.BPF.btf.ext.Header` with type `u8`.
    flags: u8,

    /// Field of `std.os.linux.BPF.btf.ext.Header` with type `u32`.
    hdr_len: u32,

    /// All offsets are in bytes relative to the end of this header
    func_info_off: u32,

    /// Field of `std.os.linux.BPF.btf.ext.Header` with type `u32`.
    func_info_len: u32,

    /// Field of `std.os.linux.BPF.btf.ext.Header` with type `u32`.
    line_info_off: u32,

    /// Field of `std.os.linux.BPF.btf.ext.Header` with type `u32`.
    line_info_len: u32,
  };

  /// The `std.os.linux.BPF.btf.ext.InfoSec` struct in `std.os.linux.BPF.btf.ext`.
  pub const InfoSec = struct {

    /// Field of `std.os.linux.BPF.btf.ext.InfoSec` with type `u32`.
    sec_name_off: u32,

    /// Field of `std.os.linux.BPF.btf.ext.InfoSec` with type `u32`.
    num_info: u32,
  };
};
