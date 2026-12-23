const std = @import("std");

/// Access `std.os.linux.BPF` after `const std = @import("std");`.
pub const BPF = struct {

  /// Use `std.os.linux.BPF.LD` from `std.os.linux.BPF`. Defined as `0x00`.
  pub const LD = 0x00;

  /// Use `std.os.linux.BPF.LDX` from `std.os.linux.BPF`. Defined as `0x01`.
  pub const LDX = 0x01;

  /// Use `std.os.linux.BPF.ST` from `std.os.linux.BPF`. Defined as `0x02`.
  pub const ST = 0x02;

  /// Use `std.os.linux.BPF.STX` from `std.os.linux.BPF`. Defined as `0x03`.
  pub const STX = 0x03;

  /// Use `std.os.linux.BPF.ALU` from `std.os.linux.BPF`. Defined as `0x04`.
  pub const ALU = 0x04;

  /// Use `std.os.linux.BPF.JMP` from `std.os.linux.BPF`. Defined as `0x05`.
  pub const JMP = 0x05;

  /// Use `std.os.linux.BPF.RET` from `std.os.linux.BPF`. Defined as `0x06`.
  pub const RET = 0x06;

  /// Use `std.os.linux.BPF.MISC` from `std.os.linux.BPF`. Defined as `0x07`.
  pub const MISC = 0x07;

  /// 32-bit
  pub const W = 0x00;

  /// 16-bit
  pub const H = 0x08;

  /// 8-bit
  pub const B = 0x10;

  /// 64-bit
  pub const DW = 0x18;

  /// Use `std.os.linux.BPF.IMM` from `std.os.linux.BPF`. Defined as `0x00`.
  pub const IMM = 0x00;

  /// Use `std.os.linux.BPF.ABS` from `std.os.linux.BPF`. Defined as `0x20`.
  pub const ABS = 0x20;

  /// Use `std.os.linux.BPF.IND` from `std.os.linux.BPF`. Defined as `0x40`.
  pub const IND = 0x40;

  /// Use `std.os.linux.BPF.MEM` from `std.os.linux.BPF`. Defined as `0x60`.
  pub const MEM = 0x60;

  /// Use `std.os.linux.BPF.LEN` from `std.os.linux.BPF`. Defined as `0x80`.
  pub const LEN = 0x80;

  /// Use `std.os.linux.BPF.MSH` from `std.os.linux.BPF`. Defined as `0xa0`.
  pub const MSH = 0xa0;

  /// Use `std.os.linux.BPF.ADD` from `std.os.linux.BPF`. Defined as `0x00`.
  pub const ADD = 0x00;

  /// Use `std.os.linux.BPF.SUB` from `std.os.linux.BPF`. Defined as `0x10`.
  pub const SUB = 0x10;

  /// Use `std.os.linux.BPF.MUL` from `std.os.linux.BPF`. Defined as `0x20`.
  pub const MUL = 0x20;

  /// Use `std.os.linux.BPF.DIV` from `std.os.linux.BPF`. Defined as `0x30`.
  pub const DIV = 0x30;

  /// Use `std.os.linux.BPF.OR` from `std.os.linux.BPF`. Defined as `0x40`.
  pub const OR = 0x40;

  /// Use `std.os.linux.BPF.AND` from `std.os.linux.BPF`. Defined as `0x50`.
  pub const AND = 0x50;

  /// Use `std.os.linux.BPF.LSH` from `std.os.linux.BPF`. Defined as `0x60`.
  pub const LSH = 0x60;

  /// Use `std.os.linux.BPF.RSH` from `std.os.linux.BPF`. Defined as `0x70`.
  pub const RSH = 0x70;

  /// Use `std.os.linux.BPF.NEG` from `std.os.linux.BPF`. Defined as `0x80`.
  pub const NEG = 0x80;

  /// Use `std.os.linux.BPF.MOD` from `std.os.linux.BPF`. Defined as `0x90`.
  pub const MOD = 0x90;

  /// Use `std.os.linux.BPF.XOR` from `std.os.linux.BPF`. Defined as `0xa0`.
  pub const XOR = 0xa0;

  /// Use `std.os.linux.BPF.JA` from `std.os.linux.BPF`. Defined as `0x00`.
  pub const JA = 0x00;

  /// Use `std.os.linux.BPF.JEQ` from `std.os.linux.BPF`. Defined as `0x10`.
  pub const JEQ = 0x10;

  /// Use `std.os.linux.BPF.JGT` from `std.os.linux.BPF`. Defined as `0x20`.
  pub const JGT = 0x20;

  /// Use `std.os.linux.BPF.JGE` from `std.os.linux.BPF`. Defined as `0x30`.
  pub const JGE = 0x30;

  /// Use `std.os.linux.BPF.JSET` from `std.os.linux.BPF`. Defined as `0x40`.
  pub const JSET = 0x40;

  /// copy A into X
  pub const TAX = 0x00;

  /// copy X into A
  pub const TXA = 0x80;

  /// Use `std.os.linux.BPF.K` from `std.os.linux.BPF`. Defined as `0x00`.
  pub const K = 0x00;

  /// Use `std.os.linux.BPF.X` from `std.os.linux.BPF`. Defined as `0x08`.
  pub const X = 0x08;

  /// Use `std.os.linux.BPF.MAXINSNS` from `std.os.linux.BPF`. Defined as `4096`.
  pub const MAXINSNS = 4096;

  /// jmp mode in word width
  pub const JMP32 = 0x06;

  /// alu mode in double word width
  pub const ALU64 = 0x07;

  /// exclusive add
  pub const XADD = 0xc0;

  /// mov reg to reg
  pub const MOV = 0xb0;

  /// sign extending arithmetic shift right */
  pub const ARSH = 0xc0;

  /// flags for endianness conversion:
  pub const END = 0xd0;

  /// convert to little-endian */
  pub const TO_LE = 0x00;

  /// convert to big-endian
  pub const TO_BE = 0x08;

  /// Use `std.os.linux.BPF.FROM_LE` from `std.os.linux.BPF`. Defined as `TO_LE`.
  pub const FROM_LE = TO_LE;

  /// Use `std.os.linux.BPF.FROM_BE` from `std.os.linux.BPF`. Defined as `TO_BE`.
  pub const FROM_BE = TO_BE;

  /// jump != *
  pub const JNE = 0x50;

  /// LT is unsigned, '<'
  pub const JLT = 0xa0;

  /// LE is unsigned, '<=' *
  pub const JLE = 0xb0;

  /// SGT is signed '>', GT in x86
  pub const JSGT = 0x60;

  /// SGE is signed '>=', GE in x86
  pub const JSGE = 0x70;

  /// SLT is signed, '<'
  pub const JSLT = 0xc0;

  /// SLE is signed, '<='
  pub const JSLE = 0xd0;

  /// function call
  pub const CALL = 0x80;

  /// function return
  pub const EXIT = 0x90;

  /// Flag for prog_attach command. If a sub-cgroup installs some bpf program, the
  /// program in this cgroup yields to sub-cgroup program.
  pub const F_ALLOW_OVERRIDE = 0x1;

  /// Flag for prog_attach command. If a sub-cgroup installs some bpf program,
  /// that cgroup program gets run in addition to the program in this cgroup.
  pub const F_ALLOW_MULTI = 0x2;

  /// Flag for prog_attach command.
  pub const F_REPLACE = 0x4;

  /// If BPF_F_STRICT_ALIGNMENT is used in BPF_PROG_LOAD command, the verifier
  /// will perform strict alignment checking as if the kernel has been built with
  /// CONFIG_EFFICIENT_UNALIGNED_ACCESS not set, and NET_IP_ALIGN defined to 2.
  pub const F_STRICT_ALIGNMENT = 0x1;

  /// If BPF_F_ANY_ALIGNMENT is used in BPF_PROF_LOAD command, the verifier will
  /// allow any alignment whatsoever. On platforms with strict alignment
  /// requirements for loads and stores (such as sparc and mips) the verifier
  /// validates that all loads and stores provably follow this requirement. This
  /// flag turns that checking and enforcement off.
  ///
  /// It is mostly used for testing when we want to validate the context and
  /// memory access aspects of the verifier, but because of an unaligned access
  /// the alignment check would trigger before the one we are interested in.
  pub const F_ANY_ALIGNMENT = 0x2;

  /// BPF_F_TEST_RND_HI32 is used in BPF_PROG_LOAD command for testing purpose.
  /// Verifier does sub-register def/use analysis and identifies instructions
  /// whose def only matters for low 32-bit, high 32-bit is never referenced later
  /// through implicit zero extension. Therefore verifier notifies JIT back-ends
  /// that it is safe to ignore clearing high 32-bit for these instructions. This
  /// saves some back-ends a lot of code-gen. However such optimization is not
  /// necessary on some arches, for example x86_64, arm64 etc, whose JIT back-ends
  /// hence hasn't used verifier's analysis result. But, we really want to have a
  /// way to be able to verify the correctness of the described optimization on
  /// x86_64 on which testsuites are frequently exercised.
  ///
  /// So, this flag is introduced. Once it is set, verifier will randomize high
  /// 32-bit for those instructions who has been identified as safe to ignore
  /// them. Then, if verifier is not doing correct analysis, such randomization
  /// will regress tests to expose bugs.
  pub const F_TEST_RND_HI32 = 0x4;

  /// If BPF_F_SLEEPABLE is used in BPF_PROG_LOAD command, the verifier will
  /// restrict map and helper usage for such programs. Sleepable BPF programs can
  /// only be attached to hooks where kernel execution context allows sleeping.
  /// Such programs are allowed to use helpers that may sleep like
  /// bpf_copy_from_user().
  pub const F_SLEEPABLE = 0x10;

  /// When BPF ldimm64's insn[0].src_reg != 0 then this can have two extensions:
  /// insn[0].src_reg:  BPF_PSEUDO_MAP_FD   BPF_PSEUDO_MAP_VALUE
  /// insn[0].imm:      map fd              map fd
  /// insn[1].imm:      0                   offset into value
  /// insn[0].off:      0                   0
  /// insn[1].off:      0                   0
  /// ldimm64 rewrite:  address of map      address of map[0]+offset
  /// verifier type:    CONST_PTR_TO_MAP    PTR_TO_MAP_VALUE
  pub const PSEUDO_MAP_FD = 1;

  /// Use `std.os.linux.BPF.PSEUDO_MAP_VALUE` from `std.os.linux.BPF`. Defined as `2`.
  pub const PSEUDO_MAP_VALUE = 2;

  /// when bpf_call->src_reg == BPF_PSEUDO_CALL, bpf_call->imm == pc-relative
  /// offset to another bpf function
  pub const PSEUDO_CALL = 1;

  /// flag for BPF_MAP_UPDATE_ELEM command. create new element or update existing
  pub const ANY = 0;

  /// flag for BPF_MAP_UPDATE_ELEM command. create new element if it didn't exist
  pub const NOEXIST = 1;

  /// flag for BPF_MAP_UPDATE_ELEM command. update existing element
  pub const EXIST = 2;

  /// flag for BPF_MAP_UPDATE_ELEM command. spin_lock-ed map_lookup/map_update
  pub const F_LOCK = 4;

  /// flag for BPF_MAP_CREATE command */
  pub const BPF_F_NO_PREALLOC = 0x1;

  /// flag for BPF_MAP_CREATE command. Instead of having one common LRU list in
  /// the BPF_MAP_TYPE_LRU_[PERCPU_]HASH map, use a percpu LRU list which can
  /// scale and perform better. Note, the LRU nodes (including free nodes) cannot
  /// be moved across different LRU lists.
  pub const BPF_F_NO_COMMON_LRU = 0x2;

  /// flag for BPF_MAP_CREATE command. Specify numa node during map creation
  pub const BPF_F_NUMA_NODE = 0x4;

  /// flag for BPF_MAP_CREATE command. Flags for BPF object read access from
  /// syscall side
  pub const BPF_F_RDONLY = 0x8;

  /// flag for BPF_MAP_CREATE command. Flags for BPF object write access from
  /// syscall side
  pub const BPF_F_WRONLY = 0x10;

  /// flag for BPF_MAP_CREATE command. Flag for stack_map, store build_id+offset
  /// instead of pointer
  pub const BPF_F_STACK_BUILD_ID = 0x20;

  /// flag for BPF_MAP_CREATE command. Zero-initialize hash function seed. This
  /// should only be used for testing.
  pub const BPF_F_ZERO_SEED = 0x40;

  /// flag for BPF_MAP_CREATE command Flags for accessing BPF object from program
  /// side.
  pub const BPF_F_RDONLY_PROG = 0x80;

  /// flag for BPF_MAP_CREATE command. Flags for accessing BPF object from program
  /// side.
  pub const BPF_F_WRONLY_PROG = 0x100;

  /// flag for BPF_MAP_CREATE command. Clone map from listener for newly accepted
  /// socket
  pub const BPF_F_CLONE = 0x200;

  /// flag for BPF_MAP_CREATE command. Enable memory-mapping BPF map
  pub const BPF_F_MMAPABLE = 0x400;

  /// These values correspond to "syscalls" within the BPF program's environment,
  /// each one is documented in std.os.linux.BPF.kern
  pub const Helper = enum {

    /// Use `.unspec` when a `std.os.linux.BPF.Helper` value is expected.
    unspec,

    /// Use `.map_lookup_elem` when a `std.os.linux.BPF.Helper` value is expected.
    map_lookup_elem,

    /// Use `.map_update_elem` when a `std.os.linux.BPF.Helper` value is expected.
    map_update_elem,

    /// Use `.map_delete_elem` when a `std.os.linux.BPF.Helper` value is expected.
    map_delete_elem,

    /// Use `.probe_read` when a `std.os.linux.BPF.Helper` value is expected.
    probe_read,

    /// Use `.ktime_get_ns` when a `std.os.linux.BPF.Helper` value is expected.
    ktime_get_ns,

    /// Use `.trace_printk` when a `std.os.linux.BPF.Helper` value is expected.
    trace_printk,

    /// Use `.get_prandom_u32` when a `std.os.linux.BPF.Helper` value is expected.
    get_prandom_u32,

    /// Use `.get_smp_processor_id` when a `std.os.linux.BPF.Helper` value is expected.
    get_smp_processor_id,

    /// Use `.skb_store_bytes` when a `std.os.linux.BPF.Helper` value is expected.
    skb_store_bytes,

    /// Use `.l3_csum_replace` when a `std.os.linux.BPF.Helper` value is expected.
    l3_csum_replace,

    /// Use `.l4_csum_replace` when a `std.os.linux.BPF.Helper` value is expected.
    l4_csum_replace,

    /// Use `.tail_call` when a `std.os.linux.BPF.Helper` value is expected.
    tail_call,

    /// Use `.clone_redirect` when a `std.os.linux.BPF.Helper` value is expected.
    clone_redirect,

    /// Use `.get_current_pid_tgid` when a `std.os.linux.BPF.Helper` value is expected.
    get_current_pid_tgid,

    /// Use `.get_current_uid_gid` when a `std.os.linux.BPF.Helper` value is expected.
    get_current_uid_gid,

    /// Use `.get_current_comm` when a `std.os.linux.BPF.Helper` value is expected.
    get_current_comm,

    /// Use `.get_cgroup_classid` when a `std.os.linux.BPF.Helper` value is expected.
    get_cgroup_classid,

    /// Use `.skb_vlan_push` when a `std.os.linux.BPF.Helper` value is expected.
    skb_vlan_push,

    /// Use `.skb_vlan_pop` when a `std.os.linux.BPF.Helper` value is expected.
    skb_vlan_pop,

    /// Use `.skb_get_tunnel_key` when a `std.os.linux.BPF.Helper` value is expected.
    skb_get_tunnel_key,

    /// Use `.skb_set_tunnel_key` when a `std.os.linux.BPF.Helper` value is expected.
    skb_set_tunnel_key,

    /// Use `.perf_event_read` when a `std.os.linux.BPF.Helper` value is expected.
    perf_event_read,

    /// Use `.redirect` when a `std.os.linux.BPF.Helper` value is expected.
    redirect,

    /// Use `.get_route_realm` when a `std.os.linux.BPF.Helper` value is expected.
    get_route_realm,

    /// Use `.perf_event_output` when a `std.os.linux.BPF.Helper` value is expected.
    perf_event_output,

    /// Use `.skb_load_bytes` when a `std.os.linux.BPF.Helper` value is expected.
    skb_load_bytes,

    /// Use `.get_stackid` when a `std.os.linux.BPF.Helper` value is expected.
    get_stackid,

    /// Use `.csum_diff` when a `std.os.linux.BPF.Helper` value is expected.
    csum_diff,

    /// Use `.skb_get_tunnel_opt` when a `std.os.linux.BPF.Helper` value is expected.
    skb_get_tunnel_opt,

    /// Use `.skb_set_tunnel_opt` when a `std.os.linux.BPF.Helper` value is expected.
    skb_set_tunnel_opt,

    /// Use `.skb_change_proto` when a `std.os.linux.BPF.Helper` value is expected.
    skb_change_proto,

    /// Use `.skb_change_type` when a `std.os.linux.BPF.Helper` value is expected.
    skb_change_type,

    /// Use `.skb_under_cgroup` when a `std.os.linux.BPF.Helper` value is expected.
    skb_under_cgroup,

    /// Use `.get_hash_recalc` when a `std.os.linux.BPF.Helper` value is expected.
    get_hash_recalc,

    /// Use `.get_current_task` when a `std.os.linux.BPF.Helper` value is expected.
    get_current_task,

    /// Use `.probe_write_user` when a `std.os.linux.BPF.Helper` value is expected.
    probe_write_user,

    /// Use `.current_task_under_cgroup` when a `std.os.linux.BPF.Helper` value is expected.
    current_task_under_cgroup,

    /// Use `.skb_change_tail` when a `std.os.linux.BPF.Helper` value is expected.
    skb_change_tail,

    /// Use `.skb_pull_data` when a `std.os.linux.BPF.Helper` value is expected.
    skb_pull_data,

    /// Use `.csum_update` when a `std.os.linux.BPF.Helper` value is expected.
    csum_update,

    /// Use `.set_hash_invalid` when a `std.os.linux.BPF.Helper` value is expected.
    set_hash_invalid,

    /// Use `.get_numa_node_id` when a `std.os.linux.BPF.Helper` value is expected.
    get_numa_node_id,

    /// Use `.skb_change_head` when a `std.os.linux.BPF.Helper` value is expected.
    skb_change_head,

    /// Use `.xdp_adjust_head` when a `std.os.linux.BPF.Helper` value is expected.
    xdp_adjust_head,

    /// Use `.probe_read_str` when a `std.os.linux.BPF.Helper` value is expected.
    probe_read_str,

    /// Use `.get_socket_cookie` when a `std.os.linux.BPF.Helper` value is expected.
    get_socket_cookie,

    /// Use `.get_socket_uid` when a `std.os.linux.BPF.Helper` value is expected.
    get_socket_uid,

    /// Use `.set_hash` when a `std.os.linux.BPF.Helper` value is expected.
    set_hash,

    /// Use `.setsockopt` when a `std.os.linux.BPF.Helper` value is expected.
    setsockopt,

    /// Use `.skb_adjust_room` when a `std.os.linux.BPF.Helper` value is expected.
    skb_adjust_room,

    /// Use `.redirect_map` when a `std.os.linux.BPF.Helper` value is expected.
    redirect_map,

    /// Use `.sk_redirect_map` when a `std.os.linux.BPF.Helper` value is expected.
    sk_redirect_map,

    /// Use `.sock_map_update` when a `std.os.linux.BPF.Helper` value is expected.
    sock_map_update,

    /// Use `.xdp_adjust_meta` when a `std.os.linux.BPF.Helper` value is expected.
    xdp_adjust_meta,

    /// Use `.perf_event_read_value` when a `std.os.linux.BPF.Helper` value is expected.
    perf_event_read_value,

    /// Use `.perf_prog_read_value` when a `std.os.linux.BPF.Helper` value is expected.
    perf_prog_read_value,

    /// Use `.getsockopt` when a `std.os.linux.BPF.Helper` value is expected.
    getsockopt,

    /// Use `.override_return` when a `std.os.linux.BPF.Helper` value is expected.
    override_return,

    /// Use `.sock_ops_cb_flags_set` when a `std.os.linux.BPF.Helper` value is expected.
    sock_ops_cb_flags_set,

    /// Use `.msg_redirect_map` when a `std.os.linux.BPF.Helper` value is expected.
    msg_redirect_map,

    /// Use `.msg_apply_bytes` when a `std.os.linux.BPF.Helper` value is expected.
    msg_apply_bytes,

    /// Use `.msg_cork_bytes` when a `std.os.linux.BPF.Helper` value is expected.
    msg_cork_bytes,

    /// Use `.msg_pull_data` when a `std.os.linux.BPF.Helper` value is expected.
    msg_pull_data,

    /// Use `.bind` when a `std.os.linux.BPF.Helper` value is expected.
    bind,

    /// Use `.xdp_adjust_tail` when a `std.os.linux.BPF.Helper` value is expected.
    xdp_adjust_tail,

    /// Use `.skb_get_xfrm_state` when a `std.os.linux.BPF.Helper` value is expected.
    skb_get_xfrm_state,

    /// Use `.get_stack` when a `std.os.linux.BPF.Helper` value is expected.
    get_stack,

    /// Use `.skb_load_bytes_relative` when a `std.os.linux.BPF.Helper` value is expected.
    skb_load_bytes_relative,

    /// Use `.fib_lookup` when a `std.os.linux.BPF.Helper` value is expected.
    fib_lookup,

    /// Use `.sock_hash_update` when a `std.os.linux.BPF.Helper` value is expected.
    sock_hash_update,

    /// Use `.msg_redirect_hash` when a `std.os.linux.BPF.Helper` value is expected.
    msg_redirect_hash,

    /// Use `.sk_redirect_hash` when a `std.os.linux.BPF.Helper` value is expected.
    sk_redirect_hash,

    /// Use `.lwt_push_encap` when a `std.os.linux.BPF.Helper` value is expected.
    lwt_push_encap,

    /// Use `.lwt_seg6_store_bytes` when a `std.os.linux.BPF.Helper` value is expected.
    lwt_seg6_store_bytes,

    /// Use `.lwt_seg6_adjust_srh` when a `std.os.linux.BPF.Helper` value is expected.
    lwt_seg6_adjust_srh,

    /// Use `.lwt_seg6_action` when a `std.os.linux.BPF.Helper` value is expected.
    lwt_seg6_action,

    /// Use `.rc_repeat` when a `std.os.linux.BPF.Helper` value is expected.
    rc_repeat,

    /// Use `.rc_keydown` when a `std.os.linux.BPF.Helper` value is expected.
    rc_keydown,

    /// Use `.skb_cgroup_id` when a `std.os.linux.BPF.Helper` value is expected.
    skb_cgroup_id,

    /// Use `.get_current_cgroup_id` when a `std.os.linux.BPF.Helper` value is expected.
    get_current_cgroup_id,

    /// Use `.get_local_storage` when a `std.os.linux.BPF.Helper` value is expected.
    get_local_storage,

    /// Use `.sk_select_reuseport` when a `std.os.linux.BPF.Helper` value is expected.
    sk_select_reuseport,

    /// Use `.skb_ancestor_cgroup_id` when a `std.os.linux.BPF.Helper` value is expected.
    skb_ancestor_cgroup_id,

    /// Use `.sk_lookup_tcp` when a `std.os.linux.BPF.Helper` value is expected.
    sk_lookup_tcp,

    /// Use `.sk_lookup_udp` when a `std.os.linux.BPF.Helper` value is expected.
    sk_lookup_udp,

    /// Use `.sk_release` when a `std.os.linux.BPF.Helper` value is expected.
    sk_release,

    /// Use `.map_push_elem` when a `std.os.linux.BPF.Helper` value is expected.
    map_push_elem,

    /// Use `.map_pop_elem` when a `std.os.linux.BPF.Helper` value is expected.
    map_pop_elem,

    /// Use `.map_peek_elem` when a `std.os.linux.BPF.Helper` value is expected.
    map_peek_elem,

    /// Use `.msg_push_data` when a `std.os.linux.BPF.Helper` value is expected.
    msg_push_data,

    /// Use `.msg_pop_data` when a `std.os.linux.BPF.Helper` value is expected.
    msg_pop_data,

    /// Use `.rc_pointer_rel` when a `std.os.linux.BPF.Helper` value is expected.
    rc_pointer_rel,

    /// Use `.spin_lock` when a `std.os.linux.BPF.Helper` value is expected.
    spin_lock,

    /// Use `.spin_unlock` when a `std.os.linux.BPF.Helper` value is expected.
    spin_unlock,

    /// Use `.sk_fullsock` when a `std.os.linux.BPF.Helper` value is expected.
    sk_fullsock,

    /// Use `.tcp_sock` when a `std.os.linux.BPF.Helper` value is expected.
    tcp_sock,

    /// Use `.skb_ecn_set_ce` when a `std.os.linux.BPF.Helper` value is expected.
    skb_ecn_set_ce,

    /// Use `.get_listener_sock` when a `std.os.linux.BPF.Helper` value is expected.
    get_listener_sock,

    /// Use `.skc_lookup_tcp` when a `std.os.linux.BPF.Helper` value is expected.
    skc_lookup_tcp,

    /// Use `.tcp_check_syncookie` when a `std.os.linux.BPF.Helper` value is expected.
    tcp_check_syncookie,

    /// Use `.sysctl_get_name` when a `std.os.linux.BPF.Helper` value is expected.
    sysctl_get_name,

    /// Use `.sysctl_get_current_value` when a `std.os.linux.BPF.Helper` value is expected.
    sysctl_get_current_value,

    /// Use `.sysctl_get_new_value` when a `std.os.linux.BPF.Helper` value is expected.
    sysctl_get_new_value,

    /// Use `.sysctl_set_new_value` when a `std.os.linux.BPF.Helper` value is expected.
    sysctl_set_new_value,

    /// Use `.strtol` when a `std.os.linux.BPF.Helper` value is expected.
    strtol,

    /// Use `.strtoul` when a `std.os.linux.BPF.Helper` value is expected.
    strtoul,

    /// Use `.sk_storage_get` when a `std.os.linux.BPF.Helper` value is expected.
    sk_storage_get,

    /// Use `.sk_storage_delete` when a `std.os.linux.BPF.Helper` value is expected.
    sk_storage_delete,

    /// Use `.send_signal` when a `std.os.linux.BPF.Helper` value is expected.
    send_signal,

    /// Use `.tcp_gen_syncookie` when a `std.os.linux.BPF.Helper` value is expected.
    tcp_gen_syncookie,

    /// Use `.skb_output` when a `std.os.linux.BPF.Helper` value is expected.
    skb_output,

    /// Use `.probe_read_user` when a `std.os.linux.BPF.Helper` value is expected.
    probe_read_user,

    /// Use `.probe_read_kernel` when a `std.os.linux.BPF.Helper` value is expected.
    probe_read_kernel,

    /// Use `.probe_read_user_str` when a `std.os.linux.BPF.Helper` value is expected.
    probe_read_user_str,

    /// Use `.probe_read_kernel_str` when a `std.os.linux.BPF.Helper` value is expected.
    probe_read_kernel_str,

    /// Use `.tcp_send_ack` when a `std.os.linux.BPF.Helper` value is expected.
    tcp_send_ack,

    /// Use `.send_signal_thread` when a `std.os.linux.BPF.Helper` value is expected.
    send_signal_thread,

    /// Use `.jiffies64` when a `std.os.linux.BPF.Helper` value is expected.
    jiffies64,

    /// Use `.read_branch_records` when a `std.os.linux.BPF.Helper` value is expected.
    read_branch_records,

    /// Use `.get_ns_current_pid_tgid` when a `std.os.linux.BPF.Helper` value is expected.
    get_ns_current_pid_tgid,

    /// Use `.xdp_output` when a `std.os.linux.BPF.Helper` value is expected.
    xdp_output,

    /// Use `.get_netns_cookie` when a `std.os.linux.BPF.Helper` value is expected.
    get_netns_cookie,

    /// Use `.get_current_ancestor_cgroup_id` when a `std.os.linux.BPF.Helper` value is expected.
    get_current_ancestor_cgroup_id,

    /// Use `.sk_assign` when a `std.os.linux.BPF.Helper` value is expected.
    sk_assign,

    /// Use `.ktime_get_boot_ns` when a `std.os.linux.BPF.Helper` value is expected.
    ktime_get_boot_ns,

    /// Use `.seq_printf` when a `std.os.linux.BPF.Helper` value is expected.
    seq_printf,

    /// Use `.seq_write` when a `std.os.linux.BPF.Helper` value is expected.
    seq_write,

    /// Use `.sk_cgroup_id` when a `std.os.linux.BPF.Helper` value is expected.
    sk_cgroup_id,

    /// Use `.sk_ancestor_cgroup_id` when a `std.os.linux.BPF.Helper` value is expected.
    sk_ancestor_cgroup_id,

    /// Use `.ringbuf_output` when a `std.os.linux.BPF.Helper` value is expected.
    ringbuf_output,

    /// Use `.ringbuf_reserve` when a `std.os.linux.BPF.Helper` value is expected.
    ringbuf_reserve,

    /// Use `.ringbuf_submit` when a `std.os.linux.BPF.Helper` value is expected.
    ringbuf_submit,

    /// Use `.ringbuf_discard` when a `std.os.linux.BPF.Helper` value is expected.
    ringbuf_discard,

    /// Use `.ringbuf_query` when a `std.os.linux.BPF.Helper` value is expected.
    ringbuf_query,

    /// Use `.csum_level` when a `std.os.linux.BPF.Helper` value is expected.
    csum_level,

    /// Use `.skc_to_tcp6_sock` when a `std.os.linux.BPF.Helper` value is expected.
    skc_to_tcp6_sock,

    /// Use `.skc_to_tcp_sock` when a `std.os.linux.BPF.Helper` value is expected.
    skc_to_tcp_sock,

    /// Use `.skc_to_tcp_timewait_sock` when a `std.os.linux.BPF.Helper` value is expected.
    skc_to_tcp_timewait_sock,

    /// Use `.skc_to_tcp_request_sock` when a `std.os.linux.BPF.Helper` value is expected.
    skc_to_tcp_request_sock,

    /// Use `.skc_to_udp6_sock` when a `std.os.linux.BPF.Helper` value is expected.
    skc_to_udp6_sock,

    /// Use `.get_task_stack` when a `std.os.linux.BPF.Helper` value is expected.
    get_task_stack,

    /// Use `.load_hdr_opt` when a `std.os.linux.BPF.Helper` value is expected.
    load_hdr_opt,

    /// Use `.store_hdr_opt` when a `std.os.linux.BPF.Helper` value is expected.
    store_hdr_opt,

    /// Use `.reserve_hdr_opt` when a `std.os.linux.BPF.Helper` value is expected.
    reserve_hdr_opt,

    /// Use `.inode_storage_get` when a `std.os.linux.BPF.Helper` value is expected.
    inode_storage_get,

    /// Use `.inode_storage_delete` when a `std.os.linux.BPF.Helper` value is expected.
    inode_storage_delete,

    /// Use `.d_path` when a `std.os.linux.BPF.Helper` value is expected.
    d_path,

    /// Use `.copy_from_user` when a `std.os.linux.BPF.Helper` value is expected.
    copy_from_user,

    /// Use `.snprintf_btf` when a `std.os.linux.BPF.Helper` value is expected.
    snprintf_btf,

    /// Use `.seq_printf_btf` when a `std.os.linux.BPF.Helper` value is expected.
    seq_printf_btf,

    /// Use `.skb_cgroup_classid` when a `std.os.linux.BPF.Helper` value is expected.
    skb_cgroup_classid,

    /// Use `.redirect_neigh` when a `std.os.linux.BPF.Helper` value is expected.
    redirect_neigh,

    /// Use `.per_cpu_ptr` when a `std.os.linux.BPF.Helper` value is expected.
    per_cpu_ptr,

    /// Use `.this_cpu_ptr` when a `std.os.linux.BPF.Helper` value is expected.
    this_cpu_ptr,

    /// Use `.redirect_peer` when a `std.os.linux.BPF.Helper` value is expected.
    redirect_peer,

    /// Use `.task_storage_get` when a `std.os.linux.BPF.Helper` value is expected.
    task_storage_get,

    /// Use `.task_storage_delete` when a `std.os.linux.BPF.Helper` value is expected.
    task_storage_delete,

    /// Use `.get_current_task_btf` when a `std.os.linux.BPF.Helper` value is expected.
    get_current_task_btf,

    /// Use `.bprm_opts_set` when a `std.os.linux.BPF.Helper` value is expected.
    bprm_opts_set,

    /// Use `.ktime_get_coarse_ns` when a `std.os.linux.BPF.Helper` value is expected.
    ktime_get_coarse_ns,

    /// Use `.ima_inode_hash` when a `std.os.linux.BPF.Helper` value is expected.
    ima_inode_hash,

    /// Use `.sock_from_file` when a `std.os.linux.BPF.Helper` value is expected.
    sock_from_file,

    /// Use `.check_mtu` when a `std.os.linux.BPF.Helper` value is expected.
    check_mtu,

    /// Use `.for_each_map_elem` when a `std.os.linux.BPF.Helper` value is expected.
    for_each_map_elem,

    /// Use `.snprintf` when a `std.os.linux.BPF.Helper` value is expected.
    snprintf,

    /// Use `.sys_bpf` when a `std.os.linux.BPF.Helper` value is expected.
    sys_bpf,

    /// Use `.btf_find_by_name_kind` when a `std.os.linux.BPF.Helper` value is expected.
    btf_find_by_name_kind,

    /// Use `.sys_close` when a `std.os.linux.BPF.Helper` value is expected.
    sys_close,

    /// Use `.timer_init` when a `std.os.linux.BPF.Helper` value is expected.
    timer_init,

    /// Use `.timer_set_callback` when a `std.os.linux.BPF.Helper` value is expected.
    timer_set_callback,

    /// Use `.timer_start` when a `std.os.linux.BPF.Helper` value is expected.
    timer_start,

    /// Use `.timer_cancel` when a `std.os.linux.BPF.Helper` value is expected.
    timer_cancel,

    /// Use `.get_func_ip` when a `std.os.linux.BPF.Helper` value is expected.
    get_func_ip,

    /// Use `.get_attach_cookie` when a `std.os.linux.BPF.Helper` value is expected.
    get_attach_cookie,

    /// Use `.task_pt_regs` when a `std.os.linux.BPF.Helper` value is expected.
    task_pt_regs,

    /// Use `.get_branch_snapshot` when a `std.os.linux.BPF.Helper` value is expected.
    get_branch_snapshot,

    /// Use `.trace_vprintk` when a `std.os.linux.BPF.Helper` value is expected.
    trace_vprintk,

    /// Use `.skc_to_unix_sock` when a `std.os.linux.BPF.Helper` value is expected.
    skc_to_unix_sock,

    /// Use `.kallsyms_lookup_name` when a `std.os.linux.BPF.Helper` value is expected.
    kallsyms_lookup_name,

    /// Use `.find_vma` when a `std.os.linux.BPF.Helper` value is expected.
    find_vma,

    /// Use `.loop` when a `std.os.linux.BPF.Helper` value is expected.
    loop,

    /// Use `.strncmp` when a `std.os.linux.BPF.Helper` value is expected.
    strncmp,

    /// Use `.get_func_arg` when a `std.os.linux.BPF.Helper` value is expected.
    get_func_arg,

    /// Use `.get_func_ret` when a `std.os.linux.BPF.Helper` value is expected.
    get_func_ret,

    /// Use `.get_func_arg_cnt` when a `std.os.linux.BPF.Helper` value is expected.
    get_func_arg_cnt,

    /// Use `.get_retval` when a `std.os.linux.BPF.Helper` value is expected.
    get_retval,

    /// Use `.set_retval` when a `std.os.linux.BPF.Helper` value is expected.
    set_retval,

    /// Use `.xdp_get_buff_len` when a `std.os.linux.BPF.Helper` value is expected.
    xdp_get_buff_len,

    /// Use `.xdp_load_bytes` when a `std.os.linux.BPF.Helper` value is expected.
    xdp_load_bytes,

    /// Use `.xdp_store_bytes` when a `std.os.linux.BPF.Helper` value is expected.
    xdp_store_bytes,

    /// Use `.copy_from_user_task` when a `std.os.linux.BPF.Helper` value is expected.
    copy_from_user_task,

    /// Use `.skb_set_tstamp` when a `std.os.linux.BPF.Helper` value is expected.
    skb_set_tstamp,

    /// Use `.ima_file_hash` when a `std.os.linux.BPF.Helper` value is expected.
    ima_file_hash,

    /// Use `.kptr_xchg` when a `std.os.linux.BPF.Helper` value is expected.
    kptr_xchg,

    /// Use `.map_lookup_percpu_elem` when a `std.os.linux.BPF.Helper` value is expected.
    map_lookup_percpu_elem,

    /// Use `.skc_to_mptcp_sock` when a `std.os.linux.BPF.Helper` value is expected.
    skc_to_mptcp_sock,

    /// Use `.dynptr_from_mem` when a `std.os.linux.BPF.Helper` value is expected.
    dynptr_from_mem,

    /// Use `.ringbuf_reserve_dynptr` when a `std.os.linux.BPF.Helper` value is expected.
    ringbuf_reserve_dynptr,

    /// Use `.ringbuf_submit_dynptr` when a `std.os.linux.BPF.Helper` value is expected.
    ringbuf_submit_dynptr,

    /// Use `.ringbuf_discard_dynptr` when a `std.os.linux.BPF.Helper` value is expected.
    ringbuf_discard_dynptr,

    /// Use `.dynptr_read` when a `std.os.linux.BPF.Helper` value is expected.
    dynptr_read,

    /// Use `.dynptr_write` when a `std.os.linux.BPF.Helper` value is expected.
    dynptr_write,

    /// Use `.dynptr_data` when a `std.os.linux.BPF.Helper` value is expected.
    dynptr_data,

    /// Use `.tcp_raw_gen_syncookie_ipv4` when a `std.os.linux.BPF.Helper` value is expected.
    tcp_raw_gen_syncookie_ipv4,

    /// Use `.tcp_raw_gen_syncookie_ipv6` when a `std.os.linux.BPF.Helper` value is expected.
    tcp_raw_gen_syncookie_ipv6,

    /// Use `.tcp_raw_check_syncookie_ipv4` when a `std.os.linux.BPF.Helper` value is expected.
    tcp_raw_check_syncookie_ipv4,

    /// Use `.tcp_raw_check_syncookie_ipv6` when a `std.os.linux.BPF.Helper` value is expected.
    tcp_raw_check_syncookie_ipv6,

    /// Use `.ktime_get_tai_ns` when a `std.os.linux.BPF.Helper` value is expected.
    ktime_get_tai_ns,

    /// Use `.user_ringbuf_drain` when a `std.os.linux.BPF.Helper` value is expected.
    user_ringbuf_drain,

    /// Use `.cgrp_storage_get` when a `std.os.linux.BPF.Helper` value is expected.
    cgrp_storage_get,

    /// Use `.cgrp_storage_delete` when a `std.os.linux.BPF.Helper` value is expected.
    cgrp_storage_delete,
  };

  /// a single BPF instruction
  pub const Insn = struct {

    /// Field of `std.os.linux.BPF.Insn` with type `u8`.
    code: u8,

    /// Field of `std.os.linux.BPF.Insn` with type `u4`.
    dst: u4,

    /// Field of `std.os.linux.BPF.Insn` with type `u4`.
    src: u4,

    /// Field of `std.os.linux.BPF.Insn` with type `i16`.
    off: i16,

    /// Field of `std.os.linux.BPF.Insn` with type `i32`.
    imm: i32,

    /// r0 - r9 are general purpose 64-bit registers, r10 points to the stack
    /// frame
    pub const Reg = enum(u4) { r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10 };

    /// The `std.os.linux.BPF.Insn.AluOp` enum in `std.os.linux.BPF.Insn`.
    pub const AluOp = enum {

      /// Use `.add` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      add,

      /// Use `.sub` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      sub,

      /// Use `.mul` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      mul,

      /// Use `.div` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      div,

      /// Use `.alu_or` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      alu_or,

      /// Use `.alu_and` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      alu_and,

      /// Use `.lsh` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      lsh,

      /// Use `.rsh` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      rsh,

      /// Use `.neg` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      neg,

      /// Use `.mod` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      mod,

      /// Use `.xor` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      xor,

      /// Use `.mov` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      mov,

      /// Use `.arsh` when a `std.os.linux.BPF.Insn.AluOp` value is expected.
      arsh,
    };

    /// The `std.os.linux.BPF.Insn.Size` enum in `std.os.linux.BPF.Insn`.
    pub const Size = enum {

      /// Use `.byte` when a `std.os.linux.BPF.Insn.Size` value is expected.
      byte,

      /// Use `.half_word` when a `std.os.linux.BPF.Insn.Size` value is expected.
      half_word,

      /// Use `.word` when a `std.os.linux.BPF.Insn.Size` value is expected.
      word,

      /// Use `.double_word` when a `std.os.linux.BPF.Insn.Size` value is expected.
      double_word,
    };

    /// The `std.os.linux.BPF.Insn.JmpOp` enum in `std.os.linux.BPF.Insn`.
    pub const JmpOp = enum {

      /// Use `.ja` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      ja,

      /// Use `.jeq` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jeq,

      /// Use `.jgt` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jgt,

      /// Use `.jge` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jge,

      /// Use `.jset` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jset,

      /// Use `.jlt` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jlt,

      /// Use `.jle` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jle,

      /// Use `.jne` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jne,

      /// Use `.jsgt` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jsgt,

      /// Use `.jsge` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jsge,

      /// Use `.jslt` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jslt,

      /// Use `.jsle` when a `std.os.linux.BPF.Insn.JmpOp` value is expected.
      jsle,
    };

    /// Call `std.os.linux.BPF.Insn.alu(comptime width: comptime_int, op: AluOp, dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn alu(comptime width: comptime_int, op: AluOp, dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.mov(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn mov(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.add(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn add(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.sub(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn sub(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.mul(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn mul(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.div(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn div(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.alu_or(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn alu_or(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.alu_and(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn alu_and(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.lsh(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn lsh(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.rsh(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn rsh(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.neg(dst: Reg)`. The result type is `Insn`.
    pub fn neg(dst: Reg) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.mod(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn mod(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.xor(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn xor(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.arsh(dst: Reg, src: anytype)`. The result type is `Insn`.
    pub fn arsh(dst: Reg, src: anytype) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jmp(op: JmpOp, dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jmp(op: JmpOp, dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.ja(off: i16)`. The result type is `Insn`.
    pub fn ja(off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jeq(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jeq(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jgt(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jgt(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jge(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jge(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jlt(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jlt(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jle(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jle(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jset(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jset(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jne(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jne(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jsgt(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jsgt(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jsge(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jsge(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jslt(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jslt(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.jsle(dst: Reg, src: anytype, off: i16)`. The result type is `Insn`.
    pub fn jsle(dst: Reg, src: anytype, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.xadd(dst: Reg, src: Reg)`. The result type is `Insn`.
    pub fn xadd(dst: Reg, src: Reg) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.ld_abs(size: Size, dst: Reg, src: Reg, imm: i32)`. The result type is `Insn`.
    pub fn ld_abs(size: Size, dst: Reg, src: Reg, imm: i32) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.ld_ind(size: Size, dst: Reg, src: Reg, imm: i32)`. The result type is `Insn`.
    pub fn ld_ind(size: Size, dst: Reg, src: Reg, imm: i32) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.ldx(size: Size, dst: Reg, src: Reg, off: i16)`. The result type is `Insn`.
    pub fn ldx(size: Size, dst: Reg, src: Reg, off: i16) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.ld_dw1(dst: Reg, imm: u64)`. The result type is `Insn`.
    pub fn ld_dw1(dst: Reg, imm: u64) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.ld_dw2(imm: u64)`. The result type is `Insn`.
    pub fn ld_dw2(imm: u64) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.ld_map_fd1(dst: Reg, map_fd: fd_t)`. The result type is `Insn`.
    pub fn ld_map_fd1(dst: Reg, map_fd: fd_t) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.ld_map_fd2(map_fd: fd_t)`. The result type is `Insn`.
    pub fn ld_map_fd2(map_fd: fd_t) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.st(size: Size, dst: Reg, off: i16, imm: i32)`. The result type is `Insn`.
    pub fn st(size: Size, dst: Reg, off: i16, imm: i32) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.stx(size: Size, dst: Reg, off: i16, src: Reg)`. The result type is `Insn`.
    pub fn stx(size: Size, dst: Reg, off: i16, src: Reg) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.le(comptime size: Size, dst: Reg)`. The result type is `Insn`.
    pub fn le(comptime size: Size, dst: Reg) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.be(comptime size: Size, dst: Reg)`. The result type is `Insn`.
    pub fn be(comptime size: Size, dst: Reg) Insn { unreachable; }

    /// Call `std.os.linux.BPF.Insn.call(helper: Helper)`. The result type is `Insn`.
    pub fn call(helper: Helper) Insn { unreachable; }

    /// exit BPF program
    pub fn exit() Insn { unreachable; }
  };

  /// The `std.os.linux.BPF.Cmd` enum in `std.os.linux.BPF`.
  pub const Cmd = enum {

    /// Create  a map and return a file descriptor that refers to the map. The
    /// close-on-exec file descriptor flag is automatically enabled for the new
    /// file descriptor.
    ///
    /// uses MapCreateAttr
    map_create,

    /// Look up an element by key in a specified map and return its value.
    ///
    /// uses MapElemAttr
    map_lookup_elem,

    /// Create or update an element (key/value pair) in a specified map.
    ///
    /// uses MapElemAttr
    map_update_elem,

    /// Look up and delete an element by key in a specified map.
    ///
    /// uses MapElemAttr
    map_delete_elem,

    /// Look up an element by key in a specified map and return the key of the
    /// next element.
    map_get_next_key,

    /// Verify and load an eBPF program, returning a new file descriptor
    /// associated with the program. The close-on-exec file descriptor flag
    /// is automatically enabled for the new file descriptor.
    ///
    /// uses ProgLoadAttr
    prog_load,

    /// Pin a map or eBPF program to a path within the minimal BPF filesystem
    ///
    /// uses ObjAttr
    obj_pin,

    /// Get the file descriptor of a BPF object pinned to a certain path
    ///
    /// uses ObjAttr
    obj_get,

    /// uses ProgAttachAttr
    prog_attach,

    /// uses ProgAttachAttr
    prog_detach,

    /// uses TestRunAttr
    prog_test_run,

    /// uses GetIdAttr
    prog_get_next_id,

    /// uses GetIdAttr
    map_get_next_id,

    /// uses GetIdAttr
    prog_get_fd_by_id,

    /// uses GetIdAttr
    map_get_fd_by_id,

    /// uses InfoAttr
    obj_get_info_by_fd,

    /// uses QueryAttr
    prog_query,

    /// uses RawTracepointAttr
    raw_tracepoint_open,

    /// uses BtfLoadAttr
    btf_load,

    /// uses GetIdAttr
    btf_get_fd_by_id,

    /// uses TaskFdQueryAttr
    task_fd_query,

    /// uses MapElemAttr
    map_lookup_and_delete_elem,

    /// Use `.map_freeze` when a `std.os.linux.BPF.Cmd` value is expected.
    map_freeze,

    /// uses GetIdAttr
    btf_get_next_id,

    /// uses MapBatchAttr
    map_lookup_batch,

    /// uses MapBatchAttr
    map_lookup_and_delete_batch,

    /// uses MapBatchAttr
    map_update_batch,

    /// uses MapBatchAttr
    map_delete_batch,

    /// uses LinkCreateAttr
    link_create,

    /// uses LinkUpdateAttr
    link_update,

    /// uses GetIdAttr
    link_get_fd_by_id,

    /// uses GetIdAttr
    link_get_next_id,

    /// uses EnableStatsAttr
    enable_stats,

    /// uses IterCreateAttr
    iter_create,

    /// Use `.link_detach` when a `std.os.linux.BPF.Cmd` value is expected.
    link_detach,
  };

  /// The `std.os.linux.BPF.MapType` enum in `std.os.linux.BPF`.
  pub const MapType = enum {

    /// Use `.unspec` when a `std.os.linux.BPF.MapType` value is expected.
    unspec,

    /// Use `.hash` when a `std.os.linux.BPF.MapType` value is expected.
    hash,

    /// Use `.array` when a `std.os.linux.BPF.MapType` value is expected.
    array,

    /// Use `.prog_array` when a `std.os.linux.BPF.MapType` value is expected.
    prog_array,

    /// Use `.perf_event_array` when a `std.os.linux.BPF.MapType` value is expected.
    perf_event_array,

    /// Use `.percpu_hash` when a `std.os.linux.BPF.MapType` value is expected.
    percpu_hash,

    /// Use `.percpu_array` when a `std.os.linux.BPF.MapType` value is expected.
    percpu_array,

    /// Use `.stack_trace` when a `std.os.linux.BPF.MapType` value is expected.
    stack_trace,

    /// Use `.cgroup_array` when a `std.os.linux.BPF.MapType` value is expected.
    cgroup_array,

    /// Use `.lru_hash` when a `std.os.linux.BPF.MapType` value is expected.
    lru_hash,

    /// Use `.lru_percpu_hash` when a `std.os.linux.BPF.MapType` value is expected.
    lru_percpu_hash,

    /// Use `.lpm_trie` when a `std.os.linux.BPF.MapType` value is expected.
    lpm_trie,

    /// Use `.array_of_maps` when a `std.os.linux.BPF.MapType` value is expected.
    array_of_maps,

    /// Use `.hash_of_maps` when a `std.os.linux.BPF.MapType` value is expected.
    hash_of_maps,

    /// Use `.devmap` when a `std.os.linux.BPF.MapType` value is expected.
    devmap,

    /// Use `.sockmap` when a `std.os.linux.BPF.MapType` value is expected.
    sockmap,

    /// Use `.cpumap` when a `std.os.linux.BPF.MapType` value is expected.
    cpumap,

    /// Use `.xskmap` when a `std.os.linux.BPF.MapType` value is expected.
    xskmap,

    /// Use `.sockhash` when a `std.os.linux.BPF.MapType` value is expected.
    sockhash,

    /// Use `.cgroup_storage_deprecated` when a `std.os.linux.BPF.MapType` value is expected.
    cgroup_storage_deprecated,

    /// Use `.reuseport_sockarray` when a `std.os.linux.BPF.MapType` value is expected.
    reuseport_sockarray,

    /// Use `.percpu_cgroup_storage` when a `std.os.linux.BPF.MapType` value is expected.
    percpu_cgroup_storage,

    /// Use `.queue` when a `std.os.linux.BPF.MapType` value is expected.
    queue,

    /// Use `.stack` when a `std.os.linux.BPF.MapType` value is expected.
    stack,

    /// Use `.sk_storage` when a `std.os.linux.BPF.MapType` value is expected.
    sk_storage,

    /// Use `.devmap_hash` when a `std.os.linux.BPF.MapType` value is expected.
    devmap_hash,

    /// Use `.struct_ops` when a `std.os.linux.BPF.MapType` value is expected.
    struct_ops,

    /// An ordered and shared CPU version of perf_event_array. They have
    /// similar semantics:
    ///     - variable length records
    ///     - no blocking: when full, reservation fails
    ///     - memory mappable for ease and speed
    ///     - epoll notifications for new data, but can busy poll
    ///
    /// Ringbufs give BPF programs two sets of APIs:
    ///     - ringbuf_output() allows copy data from one place to a ring
    ///     buffer, similar to bpf_perf_event_output()
    ///     - ringbuf_reserve()/ringbuf_commit()/ringbuf_discard() split the
    ///     process into two steps. First a fixed amount of space is reserved,
    ///     if that is successful then the program gets a pointer to a chunk of
    ///     memory and can be submitted with commit() or discarded with
    ///     discard()
    ///
    /// ringbuf_output() will incur an extra memory copy, but allows to submit
    /// records of the length that's not known beforehand, and is an easy
    /// replacement for perf_event_output().
    ///
    /// ringbuf_reserve() avoids the extra memory copy but requires a known size
    /// of memory beforehand.
    ///
    /// ringbuf_query() allows to query properties of the map, 4 are currently
    /// supported:
    ///     - BPF_RB_AVAIL_DATA: amount of unconsumed data in ringbuf
    ///     - BPF_RB_RING_SIZE: returns size of ringbuf
    ///     - BPF_RB_CONS_POS/BPF_RB_PROD_POS returns current logical position
    ///     of consumer and producer respectively
    ///
    /// key size: 0
    /// value size: 0
    /// max entries: size of ringbuf, must be power of 2
    ringbuf,

    /// Use `.inode_storage` when a `std.os.linux.BPF.MapType` value is expected.
    inode_storage,

    /// Use `.task_storage` when a `std.os.linux.BPF.MapType` value is expected.
    task_storage,

    /// Use `.bloom_filter` when a `std.os.linux.BPF.MapType` value is expected.
    bloom_filter,

    /// Use `.user_ringbuf` when a `std.os.linux.BPF.MapType` value is expected.
    user_ringbuf,

    /// Use `.cgroup_storage` when a `std.os.linux.BPF.MapType` value is expected.
    cgroup_storage,

    /// Use `.arena` when a `std.os.linux.BPF.MapType` value is expected.
    arena,
  };

  /// The `std.os.linux.BPF.ProgType` enum in `std.os.linux.BPF`.
  pub const ProgType = enum {

    /// Use `.unspec` when a `std.os.linux.BPF.ProgType` value is expected.
    unspec,

    /// context type: __sk_buff
    socket_filter,

    /// context type: bpf_user_pt_regs_t
    kprobe,

    /// context type: __sk_buff
    sched_cls,

    /// context type: __sk_buff
    sched_act,

    /// context type: u64
    tracepoint,

    /// context type: xdp_md
    xdp,

    /// context type: bpf_perf_event_data
    perf_event,

    /// context type: __sk_buff
    cgroup_skb,

    /// context type: bpf_sock
    cgroup_sock,

    /// context type: __sk_buff
    lwt_in,

    /// context type: __sk_buff
    lwt_out,

    /// context type: __sk_buff
    lwt_xmit,

    /// context type: bpf_sock_ops
    sock_ops,

    /// context type: __sk_buff
    sk_skb,

    /// context type: bpf_cgroup_dev_ctx
    cgroup_device,

    /// context type: sk_msg_md
    sk_msg,

    /// context type: bpf_raw_tracepoint_args
    raw_tracepoint,

    /// context type: bpf_sock_addr
    cgroup_sock_addr,

    /// context type: __sk_buff
    lwt_seg6local,

    /// context type: u32
    lirc_mode2,

    /// context type: sk_reuseport_md
    sk_reuseport,

    /// context type: __sk_buff
    flow_dissector,

    /// context type: bpf_sysctl
    cgroup_sysctl,

    /// context type: bpf_raw_tracepoint_args
    raw_tracepoint_writable,

    /// context type: bpf_sockopt
    cgroup_sockopt,

    /// context type: void *
    tracing,

    /// context type: void *
    struct_ops,

    /// context type: void *
    ext,

    /// context type: void *
    lsm,

    /// context type: bpf_sk_lookup
    sk_lookup,

    /// context type: void *
    syscall,

    /// context type: bpf_nf_ctx
    netfilter,
  };

  /// The `std.os.linux.BPF.AttachType` enum in `std.os.linux.BPF`.
  pub const AttachType = enum {

    /// Use `.cgroup_inet_ingress` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet_ingress,

    /// Use `.cgroup_inet_egress` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet_egress,

    /// Use `.cgroup_inet_sock_create` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet_sock_create,

    /// Use `.cgroup_sock_ops` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_sock_ops,

    /// Use `.sk_skb_stream_parser` when a `std.os.linux.BPF.AttachType` value is expected.
    sk_skb_stream_parser,

    /// Use `.sk_skb_stream_verdict` when a `std.os.linux.BPF.AttachType` value is expected.
    sk_skb_stream_verdict,

    /// Use `.cgroup_device` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_device,

    /// Use `.sk_msg_verdict` when a `std.os.linux.BPF.AttachType` value is expected.
    sk_msg_verdict,

    /// Use `.cgroup_inet4_bind` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet4_bind,

    /// Use `.cgroup_inet6_bind` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet6_bind,

    /// Use `.cgroup_inet4_connect` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet4_connect,

    /// Use `.cgroup_inet6_connect` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet6_connect,

    /// Use `.cgroup_inet4_post_bind` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet4_post_bind,

    /// Use `.cgroup_inet6_post_bind` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet6_post_bind,

    /// Use `.cgroup_udp4_sendmsg` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_udp4_sendmsg,

    /// Use `.cgroup_udp6_sendmsg` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_udp6_sendmsg,

    /// Use `.lirc_mode2` when a `std.os.linux.BPF.AttachType` value is expected.
    lirc_mode2,

    /// Use `.flow_dissector` when a `std.os.linux.BPF.AttachType` value is expected.
    flow_dissector,

    /// Use `.cgroup_sysctl` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_sysctl,

    /// Use `.cgroup_udp4_recvmsg` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_udp4_recvmsg,

    /// Use `.cgroup_udp6_recvmsg` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_udp6_recvmsg,

    /// Use `.cgroup_getsockopt` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_getsockopt,

    /// Use `.cgroup_setsockopt` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_setsockopt,

    /// Use `.trace_raw_tp` when a `std.os.linux.BPF.AttachType` value is expected.
    trace_raw_tp,

    /// Use `.trace_fentry` when a `std.os.linux.BPF.AttachType` value is expected.
    trace_fentry,

    /// Use `.trace_fexit` when a `std.os.linux.BPF.AttachType` value is expected.
    trace_fexit,

    /// Use `.modify_return` when a `std.os.linux.BPF.AttachType` value is expected.
    modify_return,

    /// Use `.lsm_mac` when a `std.os.linux.BPF.AttachType` value is expected.
    lsm_mac,

    /// Use `.trace_iter` when a `std.os.linux.BPF.AttachType` value is expected.
    trace_iter,

    /// Use `.cgroup_inet4_getpeername` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet4_getpeername,

    /// Use `.cgroup_inet6_getpeername` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet6_getpeername,

    /// Use `.cgroup_inet4_getsockname` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet4_getsockname,

    /// Use `.cgroup_inet6_getsockname` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet6_getsockname,

    /// Use `.xdp_devmap` when a `std.os.linux.BPF.AttachType` value is expected.
    xdp_devmap,

    /// Use `.cgroup_inet_sock_release` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_inet_sock_release,

    /// Use `.xdp_cpumap` when a `std.os.linux.BPF.AttachType` value is expected.
    xdp_cpumap,

    /// Use `.sk_lookup` when a `std.os.linux.BPF.AttachType` value is expected.
    sk_lookup,

    /// Use `.xdp` when a `std.os.linux.BPF.AttachType` value is expected.
    xdp,

    /// Use `.sk_skb_verdict` when a `std.os.linux.BPF.AttachType` value is expected.
    sk_skb_verdict,

    /// Use `.sk_reuseport_select` when a `std.os.linux.BPF.AttachType` value is expected.
    sk_reuseport_select,

    /// Use `.sk_reuseport_select_or_migrate` when a `std.os.linux.BPF.AttachType` value is expected.
    sk_reuseport_select_or_migrate,

    /// Use `.perf_event` when a `std.os.linux.BPF.AttachType` value is expected.
    perf_event,

    /// Use `.trace_kprobe_multi` when a `std.os.linux.BPF.AttachType` value is expected.
    trace_kprobe_multi,

    /// Use `.lsm_cgroup` when a `std.os.linux.BPF.AttachType` value is expected.
    lsm_cgroup,

    /// Use `.struct_ops` when a `std.os.linux.BPF.AttachType` value is expected.
    struct_ops,

    /// Use `.netfilter` when a `std.os.linux.BPF.AttachType` value is expected.
    netfilter,

    /// Use `.tcx_ingress` when a `std.os.linux.BPF.AttachType` value is expected.
    tcx_ingress,

    /// Use `.tcx_egress` when a `std.os.linux.BPF.AttachType` value is expected.
    tcx_egress,

    /// Use `.trace_uprobe_multi` when a `std.os.linux.BPF.AttachType` value is expected.
    trace_uprobe_multi,

    /// Use `.cgroup_unix_connect` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_unix_connect,

    /// Use `.cgroup_unix_sendmsg` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_unix_sendmsg,

    /// Use `.cgroup_unix_recvmsg` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_unix_recvmsg,

    /// Use `.cgroup_unix_getpeername` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_unix_getpeername,

    /// Use `.cgroup_unix_getsockname` when a `std.os.linux.BPF.AttachType` value is expected.
    cgroup_unix_getsockname,

    /// Use `.netkit_primary` when a `std.os.linux.BPF.AttachType` value is expected.
    netkit_primary,

    /// Use `.netkit_peer` when a `std.os.linux.BPF.AttachType` value is expected.
    netkit_peer,

    /// Use `.trace_kprobe_session` when a `std.os.linux.BPF.AttachType` value is expected.
    trace_kprobe_session,
  };

  /// struct used by Cmd.map_create command
  pub const MapCreateAttr = struct {

    /// one of MapType
    map_type: u32,

    /// size of key in bytes
    key_size: u32,

    /// size of value in bytes
    value_size: u32,

    /// max number of entries in a map
    max_entries: u32,

    /// .map_create related flags
    map_flags: u32,

    /// fd pointing to the inner map
    inner_map_fd: fd_t,

    /// numa node (effective only if MapCreateFlags.numa_node is set)
    numa_node: u32,

    /// Field of `std.os.linux.BPF.MapCreateAttr` with type `[obj_name_len]u8`.
    map_name: [obj_name_len]u8,

    /// ifindex of netdev to create on
    map_ifindex: u32,

    /// fd pointing to a BTF type data
    btf_fd: fd_t,

    /// BTF type_id of the key
    btf_key_type_id: u32,

    /// BTF type_id of the value
    bpf_value_type_id: u32,

    /// BTF type_id of a kernel struct stored as the map value
    btf_vmlinux_value_type_id: u32,
  };

  /// struct used by Cmd.map_*_elem commands
  pub const MapElemAttr = struct {

    /// Field of `std.os.linux.BPF.MapElemAttr` with type `fd_t`.
    map_fd: fd_t,

    /// Field of `std.os.linux.BPF.MapElemAttr` with type `u64`.
    key: u64,

    /// Field of `std.os.linux.BPF.MapElemAttr` with type `u64`.
    flags: u64,
  };

  /// struct used by Cmd.map_*_batch commands
  pub const MapBatchAttr = struct {

    /// start batch, NULL to start from beginning
    in_batch: u64,

    /// output: next start batch
    out_batch: u64,

    /// Field of `std.os.linux.BPF.MapBatchAttr` with type `u64`.
    keys: u64,

    /// Field of `std.os.linux.BPF.MapBatchAttr` with type `u64`.
    values: u64,

    /// input/output:
    /// input: # of key/value elements
    /// output: # of filled elements
    count: u32,

    /// Field of `std.os.linux.BPF.MapBatchAttr` with type `fd_t`.
    map_fd: fd_t,

    /// Field of `std.os.linux.BPF.MapBatchAttr` with type `u64`.
    elem_flags: u64,

    /// Field of `std.os.linux.BPF.MapBatchAttr` with type `u64`.
    flags: u64,
  };

  /// struct used by Cmd.prog_load command
  pub const ProgLoadAttr = struct {

    /// one of ProgType
    prog_type: u32,

    /// Field of `std.os.linux.BPF.ProgLoadAttr` with type `u32`.
    insn_cnt: u32,

    /// Field of `std.os.linux.BPF.ProgLoadAttr` with type `u64`.
    insns: u64,

    /// Field of `std.os.linux.BPF.ProgLoadAttr` with type `u64`.
    license: u64,

    /// verbosity level of verifier
    log_level: u32,

    /// size of user buffer
    log_size: u32,

    /// user supplied buffer
    log_buf: u64,

    /// not used
    kern_version: u32,

    /// Field of `std.os.linux.BPF.ProgLoadAttr` with type `u32`.
    prog_flags: u32,

    /// Field of `std.os.linux.BPF.ProgLoadAttr` with type `[obj_name_len]u8`.
    prog_name: [obj_name_len]u8,

    /// ifindex of netdev to prep for.
    prog_ifindex: u32,

    /// For some prog types expected attach type must be known at load time to
    /// verify attach type specific parts of prog (context accesses, allowed
    /// helpers, etc).
    expected_attach_type: u32,

    /// fd pointing to BTF type data
    prog_btf_fd: fd_t,

    /// userspace bpf_func_info size
    func_info_rec_size: u32,

    /// Field of `std.os.linux.BPF.ProgLoadAttr` with type `u64`.
    func_info: u64,

    /// number of bpf_func_info records
    func_info_cnt: u32,

    /// userspace bpf_line_info size
    line_info_rec_size: u32,

    /// Field of `std.os.linux.BPF.ProgLoadAttr` with type `u64`.
    line_info: u64,

    /// number of bpf_line_info records
    line_info_cnt: u32,

    /// in-kernel BTF type id to attach to
    attact_btf_id: u32,

    /// 0 to attach to vmlinux
    attach_prog_id: u32,
  };

  /// struct used by Cmd.obj_* commands
  pub const ObjAttr = struct {

    /// Field of `std.os.linux.BPF.ObjAttr` with type `u64`.
    pathname: u64,

    /// Field of `std.os.linux.BPF.ObjAttr` with type `fd_t`.
    bpf_fd: fd_t,

    /// Field of `std.os.linux.BPF.ObjAttr` with type `u32`.
    file_flags: u32,
  };

  /// struct used by Cmd.prog_attach/detach commands
  pub const ProgAttachAttr = struct {

    /// container object to attach to
    target_fd: fd_t,

    /// eBPF program to attach
    attach_bpf_fd: fd_t,

    /// Field of `std.os.linux.BPF.ProgAttachAttr` with type `u32`.
    attach_type: u32,

    /// Field of `std.os.linux.BPF.ProgAttachAttr` with type `u32`.
    attach_flags: u32,

    /// previously attached eBPF program to replace if .replace is used
    replace_bpf_fd: fd_t,
  };

  /// struct used by Cmd.prog_test_run command
  pub const TestRunAttr = struct {

    /// Field of `std.os.linux.BPF.TestRunAttr` with type `fd_t`.
    prog_fd: fd_t,

    /// Field of `std.os.linux.BPF.TestRunAttr` with type `u32`.
    retval: u32,

    /// input: len of data_in
    data_size_in: u32,

    /// input/output: len of data_out. returns ENOSPC if data_out is too small.
    data_size_out: u32,

    /// Field of `std.os.linux.BPF.TestRunAttr` with type `u64`.
    data_in: u64,

    /// Field of `std.os.linux.BPF.TestRunAttr` with type `u64`.
    data_out: u64,

    /// Field of `std.os.linux.BPF.TestRunAttr` with type `u32`.
    repeat: u32,

    /// Field of `std.os.linux.BPF.TestRunAttr` with type `u32`.
    duration: u32,

    /// input: len of ctx_in
    ctx_size_in: u32,

    /// input/output: len of ctx_out. returns ENOSPC if ctx_out is too small.
    ctx_size_out: u32,

    /// Field of `std.os.linux.BPF.TestRunAttr` with type `u64`.
    ctx_in: u64,

    /// Field of `std.os.linux.BPF.TestRunAttr` with type `u64`.
    ctx_out: u64,
  };

  /// struct used by Cmd.*_get_*_id commands
  pub const GetIdAttr = struct {

    /// Field of `std.os.linux.BPF.GetIdAttr` with type `u32`.
    next_id: u32,

    /// Field of `std.os.linux.BPF.GetIdAttr` with type `u32`.
    open_flags: u32,
  };

  /// struct used by Cmd.obj_get_info_by_fd command
  pub const InfoAttr = struct {

    /// Field of `std.os.linux.BPF.InfoAttr` with type `fd_t`.
    bpf_fd: fd_t,

    /// Field of `std.os.linux.BPF.InfoAttr` with type `u32`.
    info_len: u32,

    /// Field of `std.os.linux.BPF.InfoAttr` with type `u64`.
    info: u64,
  };

  /// struct used by Cmd.prog_query command
  pub const QueryAttr = struct {

    /// container object to query
    target_fd: fd_t,

    /// Field of `std.os.linux.BPF.QueryAttr` with type `u32`.
    attach_type: u32,

    /// Field of `std.os.linux.BPF.QueryAttr` with type `u32`.
    query_flags: u32,

    /// Field of `std.os.linux.BPF.QueryAttr` with type `u32`.
    attach_flags: u32,

    /// Field of `std.os.linux.BPF.QueryAttr` with type `u64`.
    prog_ids: u64,

    /// Field of `std.os.linux.BPF.QueryAttr` with type `u32`.
    prog_cnt: u32,
  };

  /// struct used by Cmd.raw_tracepoint_open command
  pub const RawTracepointAttr = struct {

    /// Field of `std.os.linux.BPF.RawTracepointAttr` with type `u64`.
    name: u64,

    /// Field of `std.os.linux.BPF.RawTracepointAttr` with type `fd_t`.
    prog_fd: fd_t,
  };

  /// struct used by Cmd.btf_load command
  pub const BtfLoadAttr = struct {

    /// Field of `std.os.linux.BPF.BtfLoadAttr` with type `u64`.
    btf: u64,

    /// Field of `std.os.linux.BPF.BtfLoadAttr` with type `u64`.
    btf_log_buf: u64,

    /// Field of `std.os.linux.BPF.BtfLoadAttr` with type `u32`.
    btf_size: u32,

    /// Field of `std.os.linux.BPF.BtfLoadAttr` with type `u32`.
    btf_log_size: u32,

    /// Field of `std.os.linux.BPF.BtfLoadAttr` with type `u32`.
    btf_log_level: u32,
  };

  /// struct used by Cmd.task_fd_query
  pub const TaskFdQueryAttr = struct {

    /// input: pid
    pid: pid_t,

    /// input: fd
    fd: fd_t,

    /// input: flags
    flags: u32,

    /// input/output: buf len
    buf_len: u32,

    /// input/output:
    ///     tp_name for tracepoint
    ///     symbol for kprobe
    ///     filename for uprobe
    buf: u64,

    /// output: prod_id
    prog_id: u32,

    /// output: BPF_FD_TYPE
    fd_type: u32,

    /// output: probe_offset
    probe_offset: u64,

    /// output: probe_addr
    probe_addr: u64,
  };

  /// struct used by Cmd.link_create command
  pub const LinkCreateAttr = struct {

    /// eBPF program to attach
    prog_fd: fd_t,

    /// object to attach to
    target_fd: fd_t,

    /// Field of `std.os.linux.BPF.LinkCreateAttr` with type `u32`.
    attach_type: u32,

    /// extra flags
    flags: u32,
  };

  /// struct used by Cmd.link_update command
  pub const LinkUpdateAttr = struct {

    /// Field of `std.os.linux.BPF.LinkUpdateAttr` with type `fd_t`.
    link_fd: fd_t,

    /// new program to update link with
    new_prog_fd: fd_t,

    /// extra flags
    flags: u32,

    /// expected link's program fd, it is specified only if BPF_F_REPLACE is
    /// set in flags
    old_prog_fd: fd_t,
  };

  /// struct used by Cmd.enable_stats command
  pub const EnableStatsAttr = struct {

    /// Field of `std.os.linux.BPF.EnableStatsAttr` with type `u32`.
    type: u32,
  };

  /// struct used by Cmd.iter_create command
  pub const IterCreateAttr = struct {

    /// Field of `std.os.linux.BPF.IterCreateAttr` with type `fd_t`.
    link_fd: fd_t,

    /// Field of `std.os.linux.BPF.IterCreateAttr` with type `u32`.
    flags: u32,
  };

  /// Mega struct that is passed to the bpf() syscall
  pub const Attr = union {

    /// Use `.map_create` when a `std.os.linux.BPF.Attr` value is expected.
    map_create,

    /// Use `.map_elem` when a `std.os.linux.BPF.Attr` value is expected.
    map_elem,

    /// Use `.map_batch` when a `std.os.linux.BPF.Attr` value is expected.
    map_batch,

    /// Use `.prog_load` when a `std.os.linux.BPF.Attr` value is expected.
    prog_load,

    /// Use `.obj` when a `std.os.linux.BPF.Attr` value is expected.
    obj,

    /// Use `.prog_attach` when a `std.os.linux.BPF.Attr` value is expected.
    prog_attach,

    /// Use `.test_run` when a `std.os.linux.BPF.Attr` value is expected.
    test_run,

    /// Use `.get_id` when a `std.os.linux.BPF.Attr` value is expected.
    get_id,

    /// Use `.info` when a `std.os.linux.BPF.Attr` value is expected.
    info,

    /// Use `.query` when a `std.os.linux.BPF.Attr` value is expected.
    query,

    /// Use `.raw_tracepoint` when a `std.os.linux.BPF.Attr` value is expected.
    raw_tracepoint,

    /// Use `.btf_load` when a `std.os.linux.BPF.Attr` value is expected.
    btf_load,

    /// Use `.task_fd_query` when a `std.os.linux.BPF.Attr` value is expected.
    task_fd_query,

    /// Use `.link_create` when a `std.os.linux.BPF.Attr` value is expected.
    link_create,

    /// Use `.link_update` when a `std.os.linux.BPF.Attr` value is expected.
    link_update,

    /// Use `.enable_stats` when a `std.os.linux.BPF.Attr` value is expected.
    enable_stats,

    /// Use `.iter_create` when a `std.os.linux.BPF.Attr` value is expected.
    iter_create,
  };

  /// The `std.os.linux.BPF.Log` struct in `std.os.linux.BPF`.
  pub const Log = struct {

    /// Field of `std.os.linux.BPF.Log` with type `u32`.
    level: u32,

    /// Field of `std.os.linux.BPF.Log` with type `[]u8`.
    buf: []u8,
  };

  /// Call `std.os.linux.BPF.map_create(map_type: MapType, key_size: u32, value_size: u32, max_entries: u32)`. The result type is `!fd_t`.
  pub fn map_create(map_type: MapType, key_size: u32, value_size: u32, max_entries: u32) !fd_t { unreachable; }

  /// Call `std.os.linux.BPF.map_lookup_elem(fd: fd_t, key: []const u8, value: []u8)`. The result type is `!void`.
  pub fn map_lookup_elem(fd: fd_t, key: []const u8, value: []u8) !void { unreachable; }

  /// Call `std.os.linux.BPF.map_update_elem(fd: fd_t, key: []const u8, value: []const u8, flags: u64)`. The result type is `!void`.
  pub fn map_update_elem(fd: fd_t, key: []const u8, value: []const u8, flags: u64) !void { unreachable; }

  /// Call `std.os.linux.BPF.map_delete_elem(fd: fd_t, key: []const u8)`. The result type is `!void`.
  pub fn map_delete_elem(fd: fd_t, key: []const u8) !void { unreachable; }

  /// Call `std.os.linux.BPF.map_get_next_key(fd: fd_t, key: []const u8, next_key: []u8)`. The result type is `!bool`.
  pub fn map_get_next_key(fd: fd_t, key: []const u8, next_key: []u8) !bool { unreachable; }

  /// Call `std.os.linux.BPF.prog_load(prog_type: ProgType, insns: []const Insn, log: ?*Log, license: []const u8, kern_version: u32, flags: u32)`. The result type is `!fd_t`.
  pub fn prog_load(prog_type: ProgType, insns: []const Insn, log: ?*Log, license: []const u8, kern_version: u32, flags: u32) !fd_t { unreachable; }
};
