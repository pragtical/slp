const std = @import("std");

/// Access `std.os.linux.BPF.kern` after `const std = @import("std");`.
pub const kern = struct {

  /// Use `std.os.linux.BPF.kern.helpers` from `std.os.linux.BPF.kern`. Defined as `if (in_bpf_program) @import("helpers.zig") else struct {}`.
  pub const helpers = if (in_bpf_program) @import("helpers.zig") else struct {};

  /// Use `std.os.linux.BPF.kern.BinPrm` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const BinPrm = opaque {};

  /// Use `std.os.linux.BPF.kern.BTFPtr` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const BTFPtr = opaque {};

  /// Use `std.os.linux.BPF.kern.BpfDynPtr` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const BpfDynPtr = opaque {};

  /// Use `std.os.linux.BPF.kern.BpfRedirNeigh` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const BpfRedirNeigh = opaque {};

  /// Use `std.os.linux.BPF.kern.BpfSock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const BpfSock = opaque {};

  /// Use `std.os.linux.BPF.kern.BpfSockAddr` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const BpfSockAddr = opaque {};

  /// Use `std.os.linux.BPF.kern.BpfSockOps` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const BpfSockOps = opaque {};

  /// Use `std.os.linux.BPF.kern.BpfTimer` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const BpfTimer = opaque {};

  /// Use `std.os.linux.BPF.kern.Cgroup` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const Cgroup = opaque {};

  /// Use `std.os.linux.BPF.kern.FibLookup` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const FibLookup = opaque {};

  /// Use `std.os.linux.BPF.kern.File` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const File = opaque {};

  /// Use `std.os.linux.BPF.kern.Inode` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const Inode = opaque {};

  /// Use `std.os.linux.BPF.kern.IpHdr` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const IpHdr = opaque {};

  /// Use `std.os.linux.BPF.kern.Ipv6Hdr` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const Ipv6Hdr = opaque {};

  /// Use `std.os.linux.BPF.kern.MapDef` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const MapDef = opaque {};

  /// Use `std.os.linux.BPF.kern.MpTcpSock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const MpTcpSock = opaque {};

  /// Use `std.os.linux.BPF.kern.Path` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const Path = opaque {};

  /// Use `std.os.linux.BPF.kern.PerfEventData` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const PerfEventData = opaque {};

  /// Use `std.os.linux.BPF.kern.PerfEventValue` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const PerfEventValue = opaque {};

  /// Use `std.os.linux.BPF.kern.PidNsInfo` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const PidNsInfo = opaque {};

  /// Use `std.os.linux.BPF.kern.SeqFile` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const SeqFile = opaque {};

  /// Use `std.os.linux.BPF.kern.SkBuff` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const SkBuff = opaque {};

  /// Use `std.os.linux.BPF.kern.SkMsgMd` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const SkMsgMd = opaque {};

  /// Use `std.os.linux.BPF.kern.SkReusePortMd` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const SkReusePortMd = opaque {};

  /// Use `std.os.linux.BPF.kern.Sock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const Sock = opaque {};

  /// Use `std.os.linux.BPF.kern.Socket` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const Socket = opaque {};

  /// Use `std.os.linux.BPF.kern.SockAddr` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const SockAddr = opaque {};

  /// Use `std.os.linux.BPF.kern.SockOps` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const SockOps = opaque {};

  /// Use `std.os.linux.BPF.kern.SockTuple` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const SockTuple = opaque {};

  /// Use `std.os.linux.BPF.kern.SpinLock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const SpinLock = opaque {};

  /// Use `std.os.linux.BPF.kern.SysCtl` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const SysCtl = opaque {};

  /// Use `std.os.linux.BPF.kern.Task` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const Task = opaque {};

  /// Use `std.os.linux.BPF.kern.Tcp6Sock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const Tcp6Sock = opaque {};

  /// Use `std.os.linux.BPF.kern.TcpRequestSock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const TcpRequestSock = opaque {};

  /// Use `std.os.linux.BPF.kern.TcpSock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const TcpSock = opaque {};

  /// Use `std.os.linux.BPF.kern.TcpTimewaitSock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const TcpTimewaitSock = opaque {};

  /// Use `std.os.linux.BPF.kern.TunnelKey` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const TunnelKey = opaque {};

  /// Use `std.os.linux.BPF.kern.Udp6Sock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const Udp6Sock = opaque {};

  /// Use `std.os.linux.BPF.kern.UnixSock` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const UnixSock = opaque {};

  /// Use `std.os.linux.BPF.kern.XdpMd` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const XdpMd = opaque {};

  /// Use `std.os.linux.BPF.kern.XfrmState` from `std.os.linux.BPF.kern`. Defined as `opaque {}`.
  pub const XfrmState = opaque {};
};
