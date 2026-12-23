import "core:sys/valgrind"

// Use `import "core:sys/valgrind"` for valgrind support. The module provides `added_leak_check`, `changed_leak_check`, `check_mem_is_addressable` and `check_mem_is_defined`.
package sys_valgrind

  // Same as `leak_check()` but only showing the entries for which there was an increase in leaked bytes or leaked nr of blocks since the previous leak search.
  added_leak_check :: proc()

  // Same as `added_leak_check()` but showing entries with increased or decreased leaked bytes/blocks since previous leak search.
  changed_leak_check :: proc()

  // Check that memory at `raw_data(qzz)` is addressable for `len(qzz)` bytes. If suitable addressibility is not established, Valgrind prints an error message and returns the address of the first offending byte. Otherwise it returns zero.
  check_mem_is_addressable :: proc(qzz: []byte) -> uintptr

  // Check that memory at `raw_data(qzz)` is addressable and defined for `len(qzz)` bytes. If suitable addressibility and definedness are not established, Valgrind prints an error message and returns the address of the first offending byte. Otherwise it returns zero.
  check_mem_is_defined :: proc(qzz: []byte) -> uintptr

  // Counts the number of errors that have been recorded by a tool.
  count_errrors :: proc() -> uint
  // Count leak blocks for `sys.valgrind`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/valgrind/memcheck.odin#L122)
  count_leak_blocks :: proc() -> (res: Count_Result)
  // Count leaks for `sys.valgrind`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/valgrind/memcheck.odin#L110)
  count_leaks :: proc() -> (res: Count_Result)

  // Create a block-description handle. The description is an ascii string which is included in any messages pertaining to addresses within the specified memory range. Has no other effect on the properties of the memory range.
  create_block :: proc(qzz: []u8, desc: cstring) -> bool

  // Create a memory pool.
  create_mem_pool :: proc(pool: rawptr, rz_b: uintptr, is_zeroed: bool, flags: Mem_Pool_Flags)

  // Destroy a memory pool.
  destroy_mem_pool :: proc(pool: rawptr)

  // Disable reporting of addressing errors in the specified address range.
  disable_addr_error_reporting_in_range :: proc(qzz: []byte) -> uintptr

  // Disable error reporting for the current thread/ It behaves in a stack-like way, meaning you can safely call this multiple times given that `enable_error_reporting()` is called the same number of times to re-enable the error reporting. The first call of this macro disables reporting. Subsequent calls have no effect except to increase the number of `enable_error_reporting()` calls needed to re-enable reporting. Child threads do not inherit this setting from their parents; they are always created with reporting enabled.
  disable_error_reporting :: proc()

  // Discard a block-description-handle. Returns true for an invalid handle, false for a valid handle.
  discard :: proc(blk_index: uintptr) -> bool

  // Discard translation of code in the slice qzz. Useful if you are debugging a JIT-er or some such, since it provides a way to make sure valgrind will retranslate the invalidated area.
  discard_translations :: proc(qzz: []byte)

  // Dump current state of cost centres, and zero them afterwards.
  dump_stats :: proc()

  // Dump current state of cost centres, and zero them afterwards. The argument is appended to a string stating the reason which triggered the dump. This string is written as a description field into the profile data dump.
  dump_stats_at :: proc(pos_str: rawptr)

  // (Re-)enable reporting of addressing errors in the specified address range.
  enable_addr_error_reporting_in_range :: proc(qzz: []byte) -> uintptr

  // Re-enable error reporting
  enable_error_reporting :: proc()
  // Free like block for `sys.valgrind`. Delegates to `client_request_stmt(.Free_Like_Block, uintptr(addr), rz_b, 0, 0, 0)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/valgrind/valgrind.odin#L91)
  free_like_block :: proc(addr: rawptr, rz_b: uintptr)

  // Get the validity data for addresses zza and copy it into the provided zzvbits array. Return values: 0 - if not running on valgrind 1 - success 2 - [previously indicated unaligned arrays; these are now allowed] 3 - if any parts of zzsrc/zzvbits are not addressable. The metadata is not copied in cases 0, 2 or 3 so it should be impossible to segfault your system by using this call.
  get_vbits :: proc(zza, zzvbits: []byte) -> u8
  // Low-level annotate condvar signal operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_annotate_condvar_signal :: proc(cv: rawptr)
  // Low-level annotate condvar signal all operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_annotate_condvar_signal_all :: proc(cv: rawptr)
  // Low-level annotate condvar wait operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_annotate_condvar_wait :: proc(cv: rawptr)
  // Low-level barrier destroy pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_barrier_destroy_pre :: proc(bar: rawptr)
  // Low-level barrier init pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_barrier_init_pre :: proc(bar: rawptr, count: uint, resizable: bool)
  // Low-level barrier resize pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_barrier_resize_pre :: proc(bar: rawptr, new_count: uint)
  // Low-level barrier wait pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_barrier_wait_pre :: proc(bar: rawptr)
  // Low-level clean memory operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_clean_memory :: proc(qzz_start: rawptr, qzz_len: uint)
  // Low-level clean memory heap block operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_clean_memory_heap_block :: proc(qzz_blockstart: rawptr) -> int
  // Low-level clean memory slice operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_clean_memory_slice :: proc(qzz: []byte)
  // Low-level cond broadcast pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_cond_broadcast_pre :: proc(cond: rawptr)
  // Low-level cond destroy pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_cond_destroy_pre :: proc(cond: rawptr)
  // Low-level cond init post operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_cond_init_post :: proc(cond: rawptr)
  // Low-level cond signal pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_cond_signal_pre :: proc(cond: rawptr)
  // Low-level cond wait post operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_cond_wait_post :: proc(cond: rawptr, lock: rawptr) -> bool
  // Low-level cond wait pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_cond_wait_pre :: proc(cond: rawptr, lock: rawptr) -> bool
  // Low-level disable checking operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_disable_checking :: proc(qzz_start: rawptr, qzz_len: uint)
  // Low-level enable checking operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_enable_checking :: proc(qzz_start: rawptr, qzz_len: uint)
  // Low-level mutex destroy pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_mutex_destroy_pre :: proc(mutex: rawptr)
  // Low-level mutex init post operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_mutex_init_post :: proc(mutex: rawptr, mb_rec: uint)
  // Low-level mutex lock post operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_mutex_lock_post :: proc(mutex: rawptr)
  // Low-level mutex lock pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_mutex_lock_pre :: proc(mutex: rawptr, is_try_lock: bool)
  // Low-level mutex unlock post operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_mutex_unlock_post :: proc(mutex: rawptr)
  // Low-level mutex unlock pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_mutex_unlock_pre :: proc(mutex: rawptr)
  // Low-level rwlock destroy pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_rwlock_destroy_pre :: proc(lock: rawptr)
  // Low-level rwlock init post operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_rwlock_init_post :: proc(lock: rawptr)
  // Low-level rwlock lock pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_rwlock_lock_pre :: proc(lock: rawptr, is_w: bool)
  // Low-level rwlock unlock post operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_rwlock_unlock_post :: proc(lock: rawptr, is_w: bool)
  // Low-level sem destroy pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_sem_destroy_pre :: proc(sem: rawptr)
  // Low-level sem init post operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_sem_init_post :: proc(sem: rawptr, value: uint)
  // Low-level sem post pre operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_sem_post_pre :: proc(sem: rawptr)
  // Low-level sem wait post operation in `sys.valgrind`. Check the target platform’s helgrind conventions before interpreting the result.
  helgrind_sem_wait_post :: proc(sem: rawptr)
  // Inner threads for `sys.valgrind`. Delegates to `client_request_stmt(.Inner_Threads, uintptr(qzz), 0, 0, 0, 0)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/valgrind/valgrind.odin#L171)
  inner_threads :: proc(qzz: rawptr)

  // Do a full memory leak check (like `--leak-check=full`) mid-execution.
  leak_check :: proc()

  // Mark memory at `raw_data(qzz)` as addressable for `len(qzz)` bytes. Returns true when run on Valgrind and false otherwise.
  make_mem_defined :: proc(qzz: []byte) -> bool

  // Similar to `make_mem_defined(qzz)` except that addressability is not altered: bytes which are addressable are marked as defined, but those which are not addressable are left unchanged. Returns true when run on Valgrind and false otherwise.
  make_mem_defined_if_addressable :: proc(qzz: []byte) -> bool

  // Mark memory at `raw_data(qzz)` as unaddressable for `len(qzz)` bytes. Returns true when run on Valgrind and false otherwise.
  make_mem_no_access :: proc(qzz: []byte) -> bool

  // Mark memory at `raw_data(qzz)` as addressable but undefined for `len(qzz)` bytes. Returns true when run on Valgrind and false otherwise.
  make_mem_undefined :: proc(qzz: []byte) -> bool
  // Malloc like block for `sys.valgrind`. Usage: `sys_valgrind.malloc_like_block(mem, rz_b, is_zeroed)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/valgrind/valgrind.odin#L85)
  malloc_like_block :: proc(mem: []byte, rz_b: uintptr, is_zeroed: bool)

  // Map a code address to a source file name and line number. `buf64` must point to a 64-byte buffer in the caller's address space. The result will be dumped in there and is guaranteed to be zero terminated. If no info is found, the first byte is set to zero.
  map_ip_to_src_loc :: proc(addr: rawptr, buf64: ^[64]byte) -> uintptr

  // Associate a section of memory with a memory pool.
  mem_pool_alloc :: proc(pool: rawptr, mem: []byte)

  // Resize and/or move a section of memory associated with a memory pool.
  mem_pool_change :: proc(pool: rawptr, addr_a: rawptr, mem: []byte)

  // Return true if a memory pool exists
  mem_pool_exists :: proc(pool: rawptr) -> bool

  // Disassociate a section of memory from a memory pool.
  mem_pool_free :: proc(pool: rawptr, addr: rawptr)

  // Disassociate parts of a section of memory outside a particular range.
  mem_pool_trim :: proc(pool: rawptr, mem: []byte)
  // Returns `0 != client_request_expr(0, .Gdb_Monitor_Command, uintptr(rawptr(command)), 0, 0, 0, 0)`.
  monitor_command :: proc(command: cstring) -> bool

  // Resize and/or move a section of memory associated with a memory pool.
  move_mem_pool :: proc(pool_a, pool_b: rawptr)
  // Returns `client_request_expr(0, .Client_Call0, uintptr(rawptr(p)), 0, 0, 0, 0)`.
  non_simd_call0 :: proc(p: proc "c" (uintptr) -> uintptr) -> uintptr
  // Returns `client_request_expr(0, .Client_Call1, uintptr(rawptr(p)), a0, 0, 0, 0)`.
  non_simd_call1 :: proc(p: proc "c" (uintptr, uintptr) -> uintptr, a0: uintptr) -> uintptr
  // Returns `client_request_expr(0, .Client_Call2, uintptr(rawptr(p)), a0, a1, 0, 0)`.
  non_simd_call2 :: proc(p: proc "c" (uintptr, uintptr, uintptr) -> uintptr, a0, a1: uintptr) -> uintptr
  // Returns `client_request_expr(0, .Client_Call3, uintptr(rawptr(p)), a0, a1, a2, 0)`.
  non_simd_call3 :: proc(p: proc "c" (uintptr, uintptr, uintptr, uintptr) -> uintptr, a0, a1, a2: uintptr) -> uintptr

  // Do a summary memory leak check (like `--leak-check=summary`) mid-execution.
  quick_leak_check :: proc()
  // Resize inplace block for `sys.valgrind`. Usage: `sys_valgrind.resize_inplace_block(old_mem, new_size, rz_b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/sys/valgrind/valgrind.odin#L88)
  resize_inplace_block :: proc(old_mem: []byte, new_size: uint, rz_b: uintptr)

  // Returns the number of Valgrinds this code is running under 0 - running natively 1 - running under Valgrind 2 - running under Valgrind which is running under another Valgrind
  running_on_valgrind :: proc() -> uint

  // Set the validity data for addresses zza, copying it from the provided zzvbits array. Return values: 0 - if not running on valgrind 1 - success 2 - [previously indicated unaligned arrays; these are now allowed] 3 - if any parts of zza/zzvbits are not addressable. The metadata is not copied in cases 0, 2 or 3 so it should be impossible to segfault your system by using this call.
  set_vbits :: proc(zzvbits, zza: []byte) -> u8

  // Change the start and end address of the stack id with the `new_stack` slice.
  stack_change :: proc(id: uint, new_stack: []byte)

  // Unmark a section of memory associated with a stack id as being a stack.
  stack_deregister :: proc(id: uintptr)

  // Mark a section of memory as being a stack. Returns a stack id.
  stack_register :: proc(stack: []byte) -> (stack_id: uintptr)

  // Start full callgrind instrumentation if not already switched on. When cache simulation is done, it will flush the simulated cache; this will lead to an artificial cache warmup phase afterwards with cache misses which would not have happened in reality.
  start_instrumentation :: proc()

  // Stop full callgrind instrumentation if not already switched off. This flushes Valgrinds translation cache, and does no additional instrumentation afterwards, which effectivly will run at the same speed as the "none" tool (ie. at minimal slowdown). Use this to bypass Callgrind aggregation for uninteresting code parts. To start Callgrind in this mode to ignore the setup phase, use the option "--instr-atstart=no".
  stop_instrumentation :: proc()

  // Toggles collection state. The collection state specifies whether the happening of events should be noted or if they are to be ignored. Events are noted by increment of counters in a cost centre.
  toggle_collect :: proc()

  // Zero cost centres
  zero_stats :: proc()
