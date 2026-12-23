const std = @import("std");

/// Access `std.os.windows.ws2_32` after `const std = @import("std");`.
pub const ws2_32 = struct {

  /// Use `std.os.windows.ws2_32.GROUP` from `std.os.windows.ws2_32`. Defined as `u32`.
  pub const GROUP = u32;

  /// Use `std.os.windows.ws2_32.ADDRESS_FAMILY` from `std.os.windows.ws2_32`. Defined as `u16`.
  pub const ADDRESS_FAMILY = u16;

  /// Use `std.os.windows.ws2_32.socklen_t` from `std.os.windows.ws2_32`. Defined as `u32`.
  pub const socklen_t = u32;

  /// The `std.os.windows.ws2_32.TCP` struct in `std.os.windows.ws2_32`.
  pub const TCP = struct {

    /// Use `std.os.windows.ws2_32.TCP.NODELAY` from `std.os.windows.ws2_32.TCP`. Defined as `1`.
    pub const NODELAY = 1;

    /// Use `std.os.windows.ws2_32.TCP.EXPEDITED_1122` from `std.os.windows.ws2_32.TCP`. Defined as `2`.
    pub const EXPEDITED_1122 = 2;

    /// Use `std.os.windows.ws2_32.TCP.OFFLOAD_NO_PREFERENCE` from `std.os.windows.ws2_32.TCP`. Defined as `0`.
    pub const OFFLOAD_NO_PREFERENCE = 0;

    /// Use `std.os.windows.ws2_32.TCP.OFFLOAD_NOT_PREFERRED` from `std.os.windows.ws2_32.TCP`. Defined as `1`.
    pub const OFFLOAD_NOT_PREFERRED = 1;

    /// Use `std.os.windows.ws2_32.TCP.OFFLOAD_PREFERRED` from `std.os.windows.ws2_32.TCP`. Defined as `2`.
    pub const OFFLOAD_PREFERRED = 2;

    /// Use `std.os.windows.ws2_32.TCP.KEEPALIVE` from `std.os.windows.ws2_32.TCP`. Defined as `3`.
    pub const KEEPALIVE = 3;

    /// Use `std.os.windows.ws2_32.TCP.MAXSEG` from `std.os.windows.ws2_32.TCP`. Defined as `4`.
    pub const MAXSEG = 4;

    /// Use `std.os.windows.ws2_32.TCP.MAXRT` from `std.os.windows.ws2_32.TCP`. Defined as `5`.
    pub const MAXRT = 5;

    /// Use `std.os.windows.ws2_32.TCP.STDURG` from `std.os.windows.ws2_32.TCP`. Defined as `6`.
    pub const STDURG = 6;

    /// Use `std.os.windows.ws2_32.TCP.NOURG` from `std.os.windows.ws2_32.TCP`. Defined as `7`.
    pub const NOURG = 7;

    /// Use `std.os.windows.ws2_32.TCP.ATMARK` from `std.os.windows.ws2_32.TCP`. Defined as `8`.
    pub const ATMARK = 8;

    /// Use `std.os.windows.ws2_32.TCP.NOSYNRETRIES` from `std.os.windows.ws2_32.TCP`. Defined as `9`.
    pub const NOSYNRETRIES = 9;

    /// Use `std.os.windows.ws2_32.TCP.TIMESTAMPS` from `std.os.windows.ws2_32.TCP`. Defined as `10`.
    pub const TIMESTAMPS = 10;

    /// Use `std.os.windows.ws2_32.TCP.OFFLOAD_PREFERENCE` from `std.os.windows.ws2_32.TCP`. Defined as `11`.
    pub const OFFLOAD_PREFERENCE = 11;

    /// Use `std.os.windows.ws2_32.TCP.CONGESTION_ALGORITHM` from `std.os.windows.ws2_32.TCP`. Defined as `12`.
    pub const CONGESTION_ALGORITHM = 12;

    /// Use `std.os.windows.ws2_32.TCP.DELAY_FIN_ACK` from `std.os.windows.ws2_32.TCP`. Defined as `13`.
    pub const DELAY_FIN_ACK = 13;

    /// Use `std.os.windows.ws2_32.TCP.MAXRTMS` from `std.os.windows.ws2_32.TCP`. Defined as `14`.
    pub const MAXRTMS = 14;

    /// Use `std.os.windows.ws2_32.TCP.FASTOPEN` from `std.os.windows.ws2_32.TCP`. Defined as `15`.
    pub const FASTOPEN = 15;

    /// Use `std.os.windows.ws2_32.TCP.KEEPCNT` from `std.os.windows.ws2_32.TCP`. Defined as `16`.
    pub const KEEPCNT = 16;

    /// Use `std.os.windows.ws2_32.TCP.KEEPINTVL` from `std.os.windows.ws2_32.TCP`. Defined as `17`.
    pub const KEEPINTVL = 17;

    /// Use `std.os.windows.ws2_32.TCP.FAIL_CONNECT_ON_ICMP_ERROR` from `std.os.windows.ws2_32.TCP`. Defined as `18`.
    pub const FAIL_CONNECT_ON_ICMP_ERROR = 18;

    /// Use `std.os.windows.ws2_32.TCP.ICMP_ERROR_INFO` from `std.os.windows.ws2_32.TCP`. Defined as `19`.
    pub const ICMP_ERROR_INFO = 19;

    /// Use `std.os.windows.ws2_32.TCP.BSDURGENT` from `std.os.windows.ws2_32.TCP`. Defined as `28672`.
    pub const BSDURGENT = 28672;
  };

  /// The `std.os.windows.ws2_32.AF` struct in `std.os.windows.ws2_32`.
  pub const AF = struct {

    /// Use `std.os.windows.ws2_32.AF.UNSPEC` from `std.os.windows.ws2_32.AF`. Defined as `0`.
    pub const UNSPEC = 0;

    /// Use `std.os.windows.ws2_32.AF.UNIX` from `std.os.windows.ws2_32.AF`. Defined as `1`.
    pub const UNIX = 1;

    /// Use `std.os.windows.ws2_32.AF.INET` from `std.os.windows.ws2_32.AF`. Defined as `2`.
    pub const INET = 2;

    /// Use `std.os.windows.ws2_32.AF.IMPLINK` from `std.os.windows.ws2_32.AF`. Defined as `3`.
    pub const IMPLINK = 3;

    /// Use `std.os.windows.ws2_32.AF.PUP` from `std.os.windows.ws2_32.AF`. Defined as `4`.
    pub const PUP = 4;

    /// Use `std.os.windows.ws2_32.AF.CHAOS` from `std.os.windows.ws2_32.AF`. Defined as `5`.
    pub const CHAOS = 5;

    /// Use `std.os.windows.ws2_32.AF.NS` from `std.os.windows.ws2_32.AF`. Defined as `6`.
    pub const NS = 6;

    /// Use `std.os.windows.ws2_32.AF.IPX` from `std.os.windows.ws2_32.AF`. Defined as `6`.
    pub const IPX = 6;

    /// Use `std.os.windows.ws2_32.AF.ISO` from `std.os.windows.ws2_32.AF`. Defined as `7`.
    pub const ISO = 7;

    /// Use `std.os.windows.ws2_32.AF.ECMA` from `std.os.windows.ws2_32.AF`. Defined as `8`.
    pub const ECMA = 8;

    /// Use `std.os.windows.ws2_32.AF.DATAKIT` from `std.os.windows.ws2_32.AF`. Defined as `9`.
    pub const DATAKIT = 9;

    /// Use `std.os.windows.ws2_32.AF.CCITT` from `std.os.windows.ws2_32.AF`. Defined as `10`.
    pub const CCITT = 10;

    /// Use `std.os.windows.ws2_32.AF.SNA` from `std.os.windows.ws2_32.AF`. Defined as `11`.
    pub const SNA = 11;

    /// Use `std.os.windows.ws2_32.AF.DECnet` from `std.os.windows.ws2_32.AF`. Defined as `12`.
    pub const DECnet = 12;

    /// Use `std.os.windows.ws2_32.AF.DLI` from `std.os.windows.ws2_32.AF`. Defined as `13`.
    pub const DLI = 13;

    /// Use `std.os.windows.ws2_32.AF.LAT` from `std.os.windows.ws2_32.AF`. Defined as `14`.
    pub const LAT = 14;

    /// Use `std.os.windows.ws2_32.AF.HYLINK` from `std.os.windows.ws2_32.AF`. Defined as `15`.
    pub const HYLINK = 15;

    /// Use `std.os.windows.ws2_32.AF.APPLETALK` from `std.os.windows.ws2_32.AF`. Defined as `16`.
    pub const APPLETALK = 16;

    /// Use `std.os.windows.ws2_32.AF.NETBIOS` from `std.os.windows.ws2_32.AF`. Defined as `17`.
    pub const NETBIOS = 17;

    /// Use `std.os.windows.ws2_32.AF.VOICEVIEW` from `std.os.windows.ws2_32.AF`. Defined as `18`.
    pub const VOICEVIEW = 18;

    /// Use `std.os.windows.ws2_32.AF.FIREFOX` from `std.os.windows.ws2_32.AF`. Defined as `19`.
    pub const FIREFOX = 19;

    /// Use `std.os.windows.ws2_32.AF.UNKNOWN1` from `std.os.windows.ws2_32.AF`. Defined as `20`.
    pub const UNKNOWN1 = 20;

    /// Use `std.os.windows.ws2_32.AF.BAN` from `std.os.windows.ws2_32.AF`. Defined as `21`.
    pub const BAN = 21;

    /// Use `std.os.windows.ws2_32.AF.ATM` from `std.os.windows.ws2_32.AF`. Defined as `22`.
    pub const ATM = 22;

    /// Use `std.os.windows.ws2_32.AF.INET6` from `std.os.windows.ws2_32.AF`. Defined as `23`.
    pub const INET6 = 23;

    /// Use `std.os.windows.ws2_32.AF.CLUSTER` from `std.os.windows.ws2_32.AF`. Defined as `24`.
    pub const CLUSTER = 24;

    /// Use `std.os.windows.ws2_32.AF.IRDA` from `std.os.windows.ws2_32.AF`. Defined as `26`.
    pub const IRDA = 26;

    /// Use `std.os.windows.ws2_32.AF.NETDES` from `std.os.windows.ws2_32.AF`. Defined as `28`.
    pub const NETDES = 28;

    /// Use `std.os.windows.ws2_32.AF.MAX` from `std.os.windows.ws2_32.AF`. Defined as `29`.
    pub const MAX = 29;

    /// Use `std.os.windows.ws2_32.AF.TCNPROCESS` from `std.os.windows.ws2_32.AF`. Defined as `29`.
    pub const TCNPROCESS = 29;

    /// Use `std.os.windows.ws2_32.AF.TCNMESSAGE` from `std.os.windows.ws2_32.AF`. Defined as `30`.
    pub const TCNMESSAGE = 30;

    /// Use `std.os.windows.ws2_32.AF.ICLFXBM` from `std.os.windows.ws2_32.AF`. Defined as `31`.
    pub const ICLFXBM = 31;

    /// Use `std.os.windows.ws2_32.AF.BTH` from `std.os.windows.ws2_32.AF`. Defined as `32`.
    pub const BTH = 32;

    /// Use `std.os.windows.ws2_32.AF.LINK` from `std.os.windows.ws2_32.AF`. Defined as `33`.
    pub const LINK = 33;

    /// Use `std.os.windows.ws2_32.AF.HYPERV` from `std.os.windows.ws2_32.AF`. Defined as `34`.
    pub const HYPERV = 34;
  };

  /// The `std.os.windows.ws2_32.SOCK` struct in `std.os.windows.ws2_32`.
  pub const SOCK = struct {

    /// Use `std.os.windows.ws2_32.SOCK.STREAM` from `std.os.windows.ws2_32.SOCK`. Defined as `1`.
    pub const STREAM = 1;

    /// Use `std.os.windows.ws2_32.SOCK.DGRAM` from `std.os.windows.ws2_32.SOCK`. Defined as `2`.
    pub const DGRAM = 2;

    /// Use `std.os.windows.ws2_32.SOCK.RAW` from `std.os.windows.ws2_32.SOCK`. Defined as `3`.
    pub const RAW = 3;

    /// Use `std.os.windows.ws2_32.SOCK.RDM` from `std.os.windows.ws2_32.SOCK`. Defined as `4`.
    pub const RDM = 4;

    /// Use `std.os.windows.ws2_32.SOCK.SEQPACKET` from `std.os.windows.ws2_32.SOCK`. Defined as `5`.
    pub const SEQPACKET = 5;
  };

  /// The `std.os.windows.ws2_32.SOL` struct in `std.os.windows.ws2_32`.
  pub const SOL = struct {

    /// Use `std.os.windows.ws2_32.SOL.IRLMP` from `std.os.windows.ws2_32.SOL`. Defined as `255`.
    pub const IRLMP = 255;

    /// Use `std.os.windows.ws2_32.SOL.SOCKET` from `std.os.windows.ws2_32.SOL`. Defined as `65535`.
    pub const SOCKET = 65535;
  };

  /// The `std.os.windows.ws2_32.SO` struct in `std.os.windows.ws2_32`.
  pub const SO = struct {

    /// Use `std.os.windows.ws2_32.SO.DEBUG` from `std.os.windows.ws2_32.SO`. Defined as `1`.
    pub const DEBUG = 1;

    /// Use `std.os.windows.ws2_32.SO.ACCEPTCONN` from `std.os.windows.ws2_32.SO`. Defined as `2`.
    pub const ACCEPTCONN = 2;

    /// Use `std.os.windows.ws2_32.SO.REUSEADDR` from `std.os.windows.ws2_32.SO`. Defined as `4`.
    pub const REUSEADDR = 4;

    /// Use `std.os.windows.ws2_32.SO.KEEPALIVE` from `std.os.windows.ws2_32.SO`. Defined as `8`.
    pub const KEEPALIVE = 8;

    /// Use `std.os.windows.ws2_32.SO.DONTROUTE` from `std.os.windows.ws2_32.SO`. Defined as `16`.
    pub const DONTROUTE = 16;

    /// Use `std.os.windows.ws2_32.SO.BROADCAST` from `std.os.windows.ws2_32.SO`. Defined as `32`.
    pub const BROADCAST = 32;

    /// Use `std.os.windows.ws2_32.SO.USELOOPBACK` from `std.os.windows.ws2_32.SO`. Defined as `64`.
    pub const USELOOPBACK = 64;

    /// Use `std.os.windows.ws2_32.SO.LINGER` from `std.os.windows.ws2_32.SO`. Defined as `128`.
    pub const LINGER = 128;

    /// Use `std.os.windows.ws2_32.SO.OOBINLINE` from `std.os.windows.ws2_32.SO`. Defined as `256`.
    pub const OOBINLINE = 256;

    /// Use `std.os.windows.ws2_32.SO.SNDBUF` from `std.os.windows.ws2_32.SO`. Defined as `4097`.
    pub const SNDBUF = 4097;

    /// Use `std.os.windows.ws2_32.SO.RCVBUF` from `std.os.windows.ws2_32.SO`. Defined as `4098`.
    pub const RCVBUF = 4098;

    /// Use `std.os.windows.ws2_32.SO.SNDLOWAT` from `std.os.windows.ws2_32.SO`. Defined as `4099`.
    pub const SNDLOWAT = 4099;

    /// Use `std.os.windows.ws2_32.SO.RCVLOWAT` from `std.os.windows.ws2_32.SO`. Defined as `4100`.
    pub const RCVLOWAT = 4100;

    /// Use `std.os.windows.ws2_32.SO.SNDTIMEO` from `std.os.windows.ws2_32.SO`. Defined as `4101`.
    pub const SNDTIMEO = 4101;

    /// Use `std.os.windows.ws2_32.SO.RCVTIMEO` from `std.os.windows.ws2_32.SO`. Defined as `4102`.
    pub const RCVTIMEO = 4102;

    /// Use `std.os.windows.ws2_32.SO.ERROR` from `std.os.windows.ws2_32.SO`. Defined as `4103`.
    pub const ERROR = 4103;

    /// Use `std.os.windows.ws2_32.SO.TYPE` from `std.os.windows.ws2_32.SO`. Defined as `4104`.
    pub const TYPE = 4104;

    /// Use `std.os.windows.ws2_32.SO.BSP_STATE` from `std.os.windows.ws2_32.SO`. Defined as `4105`.
    pub const BSP_STATE = 4105;

    /// Use `std.os.windows.ws2_32.SO.GROUP_ID` from `std.os.windows.ws2_32.SO`. Defined as `8193`.
    pub const GROUP_ID = 8193;

    /// Use `std.os.windows.ws2_32.SO.GROUP_PRIORITY` from `std.os.windows.ws2_32.SO`. Defined as `8194`.
    pub const GROUP_PRIORITY = 8194;

    /// Use `std.os.windows.ws2_32.SO.MAX_MSG_SIZE` from `std.os.windows.ws2_32.SO`. Defined as `8195`.
    pub const MAX_MSG_SIZE = 8195;

    /// Use `std.os.windows.ws2_32.SO.CONDITIONAL_ACCEPT` from `std.os.windows.ws2_32.SO`. Defined as `12290`.
    pub const CONDITIONAL_ACCEPT = 12290;

    /// Use `std.os.windows.ws2_32.SO.PAUSE_ACCEPT` from `std.os.windows.ws2_32.SO`. Defined as `12291`.
    pub const PAUSE_ACCEPT = 12291;

    /// Use `std.os.windows.ws2_32.SO.COMPARTMENT_ID` from `std.os.windows.ws2_32.SO`. Defined as `12292`.
    pub const COMPARTMENT_ID = 12292;

    /// Use `std.os.windows.ws2_32.SO.RANDOMIZE_PORT` from `std.os.windows.ws2_32.SO`. Defined as `12293`.
    pub const RANDOMIZE_PORT = 12293;

    /// Use `std.os.windows.ws2_32.SO.PORT_SCALABILITY` from `std.os.windows.ws2_32.SO`. Defined as `12294`.
    pub const PORT_SCALABILITY = 12294;

    /// Use `std.os.windows.ws2_32.SO.REUSE_UNICASTPORT` from `std.os.windows.ws2_32.SO`. Defined as `12295`.
    pub const REUSE_UNICASTPORT = 12295;

    /// Use `std.os.windows.ws2_32.SO.REUSE_MULTICASTPORT` from `std.os.windows.ws2_32.SO`. Defined as `12296`.
    pub const REUSE_MULTICASTPORT = 12296;

    /// Use `std.os.windows.ws2_32.SO.ORIGINAL_DST` from `std.os.windows.ws2_32.SO`. Defined as `12303`.
    pub const ORIGINAL_DST = 12303;

    /// Use `std.os.windows.ws2_32.SO.PROTOCOL_INFOA` from `std.os.windows.ws2_32.SO`. Defined as `8196`.
    pub const PROTOCOL_INFOA = 8196;

    /// Use `std.os.windows.ws2_32.SO.PROTOCOL_INFOW` from `std.os.windows.ws2_32.SO`. Defined as `8197`.
    pub const PROTOCOL_INFOW = 8197;

    /// Use `std.os.windows.ws2_32.SO.CONNDATA` from `std.os.windows.ws2_32.SO`. Defined as `28672`.
    pub const CONNDATA = 28672;

    /// Use `std.os.windows.ws2_32.SO.CONNOPT` from `std.os.windows.ws2_32.SO`. Defined as `28673`.
    pub const CONNOPT = 28673;

    /// Use `std.os.windows.ws2_32.SO.DISCDATA` from `std.os.windows.ws2_32.SO`. Defined as `28674`.
    pub const DISCDATA = 28674;

    /// Use `std.os.windows.ws2_32.SO.DISCOPT` from `std.os.windows.ws2_32.SO`. Defined as `28675`.
    pub const DISCOPT = 28675;

    /// Use `std.os.windows.ws2_32.SO.CONNDATALEN` from `std.os.windows.ws2_32.SO`. Defined as `28676`.
    pub const CONNDATALEN = 28676;

    /// Use `std.os.windows.ws2_32.SO.CONNOPTLEN` from `std.os.windows.ws2_32.SO`. Defined as `28677`.
    pub const CONNOPTLEN = 28677;

    /// Use `std.os.windows.ws2_32.SO.DISCDATALEN` from `std.os.windows.ws2_32.SO`. Defined as `28678`.
    pub const DISCDATALEN = 28678;

    /// Use `std.os.windows.ws2_32.SO.DISCOPTLEN` from `std.os.windows.ws2_32.SO`. Defined as `28679`.
    pub const DISCOPTLEN = 28679;

    /// Use `std.os.windows.ws2_32.SO.OPENTYPE` from `std.os.windows.ws2_32.SO`. Defined as `28680`.
    pub const OPENTYPE = 28680;

    /// Use `std.os.windows.ws2_32.SO.SYNCHRONOUS_ALERT` from `std.os.windows.ws2_32.SO`. Defined as `16`.
    pub const SYNCHRONOUS_ALERT = 16;

    /// Use `std.os.windows.ws2_32.SO.SYNCHRONOUS_NONALERT` from `std.os.windows.ws2_32.SO`. Defined as `32`.
    pub const SYNCHRONOUS_NONALERT = 32;

    /// Use `std.os.windows.ws2_32.SO.MAXDG` from `std.os.windows.ws2_32.SO`. Defined as `28681`.
    pub const MAXDG = 28681;

    /// Use `std.os.windows.ws2_32.SO.MAXPATHDG` from `std.os.windows.ws2_32.SO`. Defined as `28682`.
    pub const MAXPATHDG = 28682;

    /// Use `std.os.windows.ws2_32.SO.UPDATE_ACCEPT_CONTEXT` from `std.os.windows.ws2_32.SO`. Defined as `28683`.
    pub const UPDATE_ACCEPT_CONTEXT = 28683;

    /// Use `std.os.windows.ws2_32.SO.CONNECT_TIME` from `std.os.windows.ws2_32.SO`. Defined as `28684`.
    pub const CONNECT_TIME = 28684;

    /// Use `std.os.windows.ws2_32.SO.UPDATE_CONNECT_CONTEXT` from `std.os.windows.ws2_32.SO`. Defined as `28688`.
    pub const UPDATE_CONNECT_CONTEXT = 28688;

    /// Use `std.os.windows.ws2_32.SO.UNIX_PATH` from `std.os.windows.ws2_32.SO`. Defined as `0x98000000`.
    pub const UNIX_PATH = 0x98000000;
  };

  /// The `std.os.windows.ws2_32.MSG` struct in `std.os.windows.ws2_32`.
  pub const MSG = struct {

    /// Use `std.os.windows.ws2_32.MSG.OOB` from `std.os.windows.ws2_32.MSG`. Defined as `0x1`.
    pub const OOB = 0x1;

    /// Use `std.os.windows.ws2_32.MSG.PEEK` from `std.os.windows.ws2_32.MSG`. Defined as `0x2`.
    pub const PEEK = 0x2;

    /// Use `std.os.windows.ws2_32.MSG.DONTROUTE` from `std.os.windows.ws2_32.MSG`. Defined as `0x4`.
    pub const DONTROUTE = 0x4;

    /// Use `std.os.windows.ws2_32.MSG.WAITALL` from `std.os.windows.ws2_32.MSG`. Defined as `0x8`.
    pub const WAITALL = 0x8;

    /// Use `std.os.windows.ws2_32.MSG.INTERRUPT` from `std.os.windows.ws2_32.MSG`. Defined as `0x10`.
    pub const INTERRUPT = 0x10;

    /// Use `std.os.windows.ws2_32.MSG.PUSH_IMMEDIATE` from `std.os.windows.ws2_32.MSG`. Defined as `0x20`.
    pub const PUSH_IMMEDIATE = 0x20;

    /// Use `std.os.windows.ws2_32.MSG.TRUNC` from `std.os.windows.ws2_32.MSG`. Defined as `0x0100`.
    pub const TRUNC = 0x0100;

    /// Use `std.os.windows.ws2_32.MSG.CTRUNC` from `std.os.windows.ws2_32.MSG`. Defined as `0x0200`.
    pub const CTRUNC = 0x0200;

    /// Use `std.os.windows.ws2_32.MSG.BCAST` from `std.os.windows.ws2_32.MSG`. Defined as `0x0400`.
    pub const BCAST = 0x0400;

    /// Use `std.os.windows.ws2_32.MSG.MCAST` from `std.os.windows.ws2_32.MSG`. Defined as `0x0800`.
    pub const MCAST = 0x0800;

    /// Use `std.os.windows.ws2_32.MSG.PARTIAL` from `std.os.windows.ws2_32.MSG`. Defined as `0x8000`.
    pub const PARTIAL = 0x8000;

    /// Use `std.os.windows.ws2_32.MSG.MAXIOVLEN` from `std.os.windows.ws2_32.MSG`. Defined as `16`.
    pub const MAXIOVLEN = 16;
  };

  /// The `std.os.windows.ws2_32.IPPROTO` struct in `std.os.windows.ws2_32`.
  pub const IPPROTO = struct {

    /// Use `std.os.windows.ws2_32.IPPROTO.IP` from `std.os.windows.ws2_32.IPPROTO`. Defined as `0`.
    pub const IP = 0;

    /// Use `std.os.windows.ws2_32.IPPROTO.ICMP` from `std.os.windows.ws2_32.IPPROTO`. Defined as `1`.
    pub const ICMP = 1;

    /// Use `std.os.windows.ws2_32.IPPROTO.IGMP` from `std.os.windows.ws2_32.IPPROTO`. Defined as `2`.
    pub const IGMP = 2;

    /// Use `std.os.windows.ws2_32.IPPROTO.GGP` from `std.os.windows.ws2_32.IPPROTO`. Defined as `3`.
    pub const GGP = 3;

    /// Use `std.os.windows.ws2_32.IPPROTO.TCP` from `std.os.windows.ws2_32.IPPROTO`. Defined as `6`.
    pub const TCP = 6;

    /// Use `std.os.windows.ws2_32.IPPROTO.PUP` from `std.os.windows.ws2_32.IPPROTO`. Defined as `12`.
    pub const PUP = 12;

    /// Use `std.os.windows.ws2_32.IPPROTO.UDP` from `std.os.windows.ws2_32.IPPROTO`. Defined as `17`.
    pub const UDP = 17;

    /// Use `std.os.windows.ws2_32.IPPROTO.IDP` from `std.os.windows.ws2_32.IPPROTO`. Defined as `22`.
    pub const IDP = 22;

    /// Use `std.os.windows.ws2_32.IPPROTO.ND` from `std.os.windows.ws2_32.IPPROTO`. Defined as `77`.
    pub const ND = 77;

    /// Use `std.os.windows.ws2_32.IPPROTO.RM` from `std.os.windows.ws2_32.IPPROTO`. Defined as `113`.
    pub const RM = 113;

    /// Use `std.os.windows.ws2_32.IPPROTO.RAW` from `std.os.windows.ws2_32.IPPROTO`. Defined as `255`.
    pub const RAW = 255;

    /// Use `std.os.windows.ws2_32.IPPROTO.MAX` from `std.os.windows.ws2_32.IPPROTO`. Defined as `256`.
    pub const MAX = 256;
  };

  /// The `std.os.windows.ws2_32.FLOWSPEC` struct in `std.os.windows.ws2_32`.
  pub const FLOWSPEC = struct {

    /// Field of `std.os.windows.ws2_32.FLOWSPEC` with type `u32`.
    TokenRate: u32,

    /// Field of `std.os.windows.ws2_32.FLOWSPEC` with type `u32`.
    TokenBucketSize: u32,

    /// Field of `std.os.windows.ws2_32.FLOWSPEC` with type `u32`.
    PeakBandwidth: u32,

    /// Field of `std.os.windows.ws2_32.FLOWSPEC` with type `u32`.
    Latency: u32,

    /// Field of `std.os.windows.ws2_32.FLOWSPEC` with type `u32`.
    DelayVariation: u32,

    /// Field of `std.os.windows.ws2_32.FLOWSPEC` with type `u32`.
    ServiceType: u32,

    /// Field of `std.os.windows.ws2_32.FLOWSPEC` with type `u32`.
    MaxSduSize: u32,

    /// Field of `std.os.windows.ws2_32.FLOWSPEC` with type `u32`.
    MinimumPolicedSize: u32,
  };

  /// The `std.os.windows.ws2_32.sockproto` struct in `std.os.windows.ws2_32`.
  pub const sockproto = struct {

    /// Field of `std.os.windows.ws2_32.sockproto` with type `u16`.
    sp_family: u16,

    /// Field of `std.os.windows.ws2_32.sockproto` with type `u16`.
    sp_protocol: u16,
  };

  /// The `std.os.windows.ws2_32.linger` struct in `std.os.windows.ws2_32`.
  pub const linger = struct {

    /// Field of `std.os.windows.ws2_32.linger` with type `u16`.
    onoff: u16,

    /// Field of `std.os.windows.ws2_32.linger` with type `u16`.
    linger: u16,
  };

  /// The `std.os.windows.ws2_32.sockaddr` struct in `std.os.windows.ws2_32`.
  pub const sockaddr = struct {

    /// Field of `std.os.windows.ws2_32.sockaddr` with type `ADDRESS_FAMILY`.
    family: ADDRESS_FAMILY,

    /// Field of `std.os.windows.ws2_32.sockaddr` with type `[14]u8`.
    data: [14]u8,

    /// Use `std.os.windows.ws2_32.sockaddr.SS_MAXSIZE` from `std.os.windows.ws2_32.sockaddr`. Defined as `128`.
    pub const SS_MAXSIZE = 128;

    /// The `std.os.windows.ws2_32.sockaddr.storage` struct in `std.os.windows.ws2_32.sockaddr`.
    pub const storage = struct {

      /// Field of `std.os.windows.ws2_32.sockaddr.storage` with type `ADDRESS_FAMILY align(8)`.
      family: ADDRESS_FAMILY align(8),

      /// Field of `std.os.windows.ws2_32.sockaddr.storage` with type `[SS_MAXSIZE - @sizeOf(ADDRESS_FAMILY)]u8`. Defaults to `undefined`.
      padding: [SS_MAXSIZE - @sizeOf(ADDRESS_FAMILY)]u8,
    };

    /// IPv4 socket address
    pub const in = struct {

      /// Field of `std.os.windows.ws2_32.sockaddr.in` with type `ADDRESS_FAMILY`. Defaults to `AF.INET`.
      family: ADDRESS_FAMILY,

      /// Field of `std.os.windows.ws2_32.sockaddr.in` with type `USHORT`.
      port: USHORT,

      /// Field of `std.os.windows.ws2_32.sockaddr.in` with type `u32`.
      addr: u32,

      /// Field of `std.os.windows.ws2_32.sockaddr.in` with type `[8]u8`. Defaults to `[8]u8{ 0, 0, 0, 0, 0, 0, 0, 0 }`.
      zero: [8]u8,
    };

    /// IPv6 socket address
    pub const in6 = struct {

      /// Field of `std.os.windows.ws2_32.sockaddr.in6` with type `ADDRESS_FAMILY`. Defaults to `AF.INET6`.
      family: ADDRESS_FAMILY,

      /// Field of `std.os.windows.ws2_32.sockaddr.in6` with type `USHORT`.
      port: USHORT,

      /// Field of `std.os.windows.ws2_32.sockaddr.in6` with type `u32`.
      flowinfo: u32,

      /// Field of `std.os.windows.ws2_32.sockaddr.in6` with type `[16]u8`.
      addr: [16]u8,

      /// Field of `std.os.windows.ws2_32.sockaddr.in6` with type `u32`.
      scope_id: u32,
    };

    /// UNIX domain socket address
    pub const un = struct {

      /// Field of `std.os.windows.ws2_32.sockaddr.un` with type `ADDRESS_FAMILY`. Defaults to `AF.UNIX`.
      family: ADDRESS_FAMILY,

      /// Field of `std.os.windows.ws2_32.sockaddr.un` with type `[108]u8`.
      path: [108]u8,
    };
  };

  /// The `std.os.windows.ws2_32.hostent` struct in `std.os.windows.ws2_32`.
  pub const hostent = struct {

    /// Field of `std.os.windows.ws2_32.hostent` with type `[*]u8`.
    h_name: [*]u8,

    /// Field of `std.os.windows.ws2_32.hostent` with type `**i8`.
    h_aliases: **i8,

    /// Field of `std.os.windows.ws2_32.hostent` with type `i16`.
    h_addrtype: i16,

    /// Field of `std.os.windows.ws2_32.hostent` with type `i16`.
    h_length: i16,

    /// Field of `std.os.windows.ws2_32.hostent` with type `**i8`.
    h_addr_list: **i8,
  };

  /// The `std.os.windows.ws2_32.timeval` struct in `std.os.windows.ws2_32`.
  pub const timeval = struct {

    /// Field of `std.os.windows.ws2_32.timeval` with type `LONG`.
    sec: LONG,

    /// Field of `std.os.windows.ws2_32.timeval` with type `LONG`.
    usec: LONG,
  };
};
