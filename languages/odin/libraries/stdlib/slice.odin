import "core:slice"

// Import `"core:slice"` to search, transform and reorder contiguous sequences. Mutating operations affect the backing array. The module provides `advance_slices`, `all_of`, `all_of_proc` and `any_of`.
package slice

  // Removes the first n elements (`elems`) from a slice of slices, spanning inner slices and dropping empty ones.
  advance_slices :: proc(slices: $S/[][]$T, elems: int) -> S
  // Test whether every element satisfies the condition. Empty input satisfies it vacuously.
  all_of :: proc(s: $S/[]$T, value: T) -> bool where intrinsics.type_is_comparable(T)
  // Test whether every element satisfies the condition. Empty input satisfies it vacuously.
  all_of_proc :: proc(s: $S/[]$T, f: proc(T) -> bool) -> bool
  // Test whether at least one element satisfies the condition. Empty input yields false.
  any_of :: proc(s: $S/[]$T, value: T) -> bool where intrinsics.type_is_comparable(T)
  // Test whether at least one element satisfies the condition. Empty input yields false.
  any_of_proc :: proc(s: $S/[]$T, f: proc(T) -> bool) -> bool
  // Returns `raw_data(array)`.
  as_ptr :: proc(array: $T/[]$E) -> [^]E
  // Search ordered input by halving the candidate interval. Sort with the same ordering before searching.
  binary_search :: proc(array: $A/[]$T, key: T) -> (index: int, found: bool)

  // Searches the given slice for the given element. If the slice is not sorted, the returned index is unspecified and meaningless.
  binary_search_by :: proc(array: $A/[]$T, key: $K, f: proc(T, K) -> Ordering) -> (index: int, found: bool)

  // Turn a `bit_set[E]` into a `[]E` e.g.: sl := slice.bitset_to_enum_slice(flag_buf[:], bs)
  bitset_to_enum_slice_with_buffer :: proc(buf: []$E, bs: $T) -> (slice: []E) where intrinsics.type_is_enum(E), intrinsics.type_bit_set_elem_type(T) == E

  // Turn a `bit_set[E]` into a `[]E`, allocates e.g.: sl := slice.bitset_to_enum_slice(bs)
  bitset_to_enum_slice_with_make :: proc(bs: $T, $E: typeid, allocator := context.allocator, loc := #caller_location) -> (slice: []E) where intrinsics.type_is_enum(E), intrinsics.type_bit_set_elem_type(T) == E

  // Turn a pointer and a length into a byte slice.
  bytes_from_ptr :: proc(ptr: rawptr, byte_count: int) -> []byte

  // copies a slice into a new slice
  clone :: proc(a: $T/[]$E, allocator := context.allocator, loc := #caller_location) -> ([]E, runtime.Allocator_Error)

  // copies slice into a new dynamic array
  clone_to_dynamic :: proc(a: $T/[]$E, allocator := context.allocator, loc := #caller_location) -> ([dynamic]E, runtime.Allocator_Error)
  // Compare the inputs lexicographically. The sign of the result gives the ordering of the first differing pair.
  cmp :: proc(a, b: $E) -> Ordering where ORD(E)
  // Compare the inputs lexicographically. The sign of the result gives the ordering of the first differing pair.
  cmp_proc :: proc($E: typeid) -> (proc(E, E) -> Ordering) where ORD(E)

  // cold_sort, cold_sort_by, and cold_sort_by_cmp sort like sort, sort_by, and sort_by_cmp with a small part of their code, and more slowly on large inputs: for sorts that rarely run, or only on a few items. Equal elements keep their original order
  cold_sort :: proc(data: $T/[]$E)

  // `less` must be a strict weak order. In particular `less(x, x)` must be `false`: use `<`, never `<=`. With any other `less`, the result is a permutation of `data` in no particular order.
  cold_sort_by :: proc(data: $T/[]$E, less: proc(i, j: E) -> bool)

  // `cmp` must be a strict weak order. In particular `cmp(x, x)` must return `.Equal`. With any other `cmp`, the result is a permutation of `data` in no particular order.
  cold_sort_by_cmp :: proc(data: $T/[]$E, cmp: proc(i, j: E) -> Ordering)
  // Combine the slices in input order into a single continuous result.
  concatenate :: proc(a: []$T/[]$E, allocator := context.allocator, loc := #caller_location) -> (res: T, err: runtime.Allocator_Error)
  // Test whether the supplied value occurs in the input.
  contains :: proc(array: $T/[]$E, value: E) -> bool where intrinsics.type_is_comparable(E)
  // Count matching elements without allocating a filtered copy.
  count :: proc(s: $S/[]$T, value: T) -> (n: int) where intrinsics.type_is_comparable(T)
  // Count matching elements without allocating a filtered copy.
  count_proc :: proc(s: $S/[]$T, f: proc(T) -> bool) -> (n: int)
  // Compute the sum of products of corresponding components. The inputs must have matching dimensions.
  dot_product :: proc(a, b: $S/[]$T) -> (r: T, ok: bool)

  // Turn a `[]E` into `bit_set[E]` e.g.: bs := slice.enum_slice_to_bitset(my_flag_slice, rl.ConfigFlags)
  enum_slice_to_bitset :: proc(enums: []$E, $T: typeid/bit_set[E]) -> (bits: T) where intrinsics.type_is_enum(E), intrinsics.type_bit_set_elem_type(T) == E

  // Convert a pointer to an enumerated array to a slice of the element type
  enumerated_array :: proc(ptr: ^$T) -> []intrinsics.type_elem_type(T)
  // Compare the operands for equality. For sequences the length and order of the elements matter.
  equal :: proc(a, b: $T/[]$E) -> bool where intrinsics.type_is_comparable(E)
  // Overwrite each element of the destination with the supplied value.
  fill :: proc(array: $T/[]$E, value: E)
  // Select elements satisfying the predicate, traversing the input in the specified direction.
  filter :: proc(s: $S/[]$U, f: proc(U) -> bool, allocator := context.allocator, loc := #caller_location) -> (res: S, err: runtime.Allocator_Error)

  // `filter_inplace` compacts the elements that pass the predicate in the slice, then returns the subslice of all the elements that have passed the predicate.
  filter_inplace :: proc(s: $S/[]$U, f: proc(U) -> bool) -> S
  // Select elements satisfying the predicate, traversing the input in the specified direction.
  filter_reverse :: proc(s: $S/[]$U, f: proc(U) -> bool, allocator := context.allocator, loc := #caller_location) -> (res: S, err: runtime.Allocator_Error)
  // Access an endpoint of the sequence without removing the element. Check for an empty input first.
  first :: proc(array: $T/[]$E) -> E
  // Obtain a pointer into the slice at the indicated end. The pointer depends on the lifetime of the backing storage.
  first_ptr :: proc(array: $T/[]$E) -> ^E

  // Turn a pointer and a length into a slice.
  from_ptr :: proc(ptr: ^$T, count: int) -> []T
  // Get for `slice`. Check `ok` before reading the other returned values. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/slice.odin#L554)
  get :: proc(array: $T/[]$E, index: int) -> (value: E, ok: bool)
  // Read pointer for `slice`. Check `ok` before reading the other returned values.
  get_ptr :: proc(array: $T/[]$E, index: int) -> (value: ^E, ok: bool)
  // Test whether the beginning of the input matches the supplied prefix.
  has_prefix :: proc(array: $T/[]$E, needle: T) -> bool where intrinsics.type_is_comparable(E)
  // Test whether the end of the input matches the supplied suffix.
  has_suffix :: proc(array: $T/[]$E, needle: T) -> bool where intrinsics.type_is_comparable(E)
  // Perform the analyse phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_analyse :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind)
  // Perform the binary median phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_binary_median :: proc(pa, pb: []$E, length: int, call: $P, $KIND: Sort_Kind) -> E

  // Each half of the buffer collects one side and is written back as a whole block of `b` items once full, into the part of `a` already read. The blocks are then put in order. Every item moves a fixed number of times, not once per level of halving.
  hodgepodge_block_partition :: proc(a, s: []$E, b: int, pivot: E, call: $P, $KIND: Sort_Kind, $FRONT: Hodgepodge_Front, $LANES: int) -> (count: int)

  // Merges `a[:mid]` and `a[mid:]`: through `s` where the shorter side fits it, from the end that side is on. Otherwise it splits both sides where the merge would, rotates the middle parts past each other, and merges each half.
  hodgepodge_cold_merge :: proc(a, s: []$E, mid: int, call: $P, $KIND: Sort_Kind)

  // Rotates `a` so that `a[left:]` comes before `a[:left]`: through `s` where either part fits it, otherwise by three reversals.
  hodgepodge_cold_rotate :: proc(a, s: []$E, left: int)

  // Merges `from[:left]` and `from[left:][:right]` into `dest`.
  hodgepodge_cross_merge :: proc(dest, from: []$E, left, right: int, call: $P, $KIND: Sort_Kind)

  // Moves every item of r to where `moves` puts it, following each cycle of the permutation from a merged item's place: every cycle passes through one, as the other items keep their order. The items of a cycle lie far apart, so the next HODGEPODGE_AHEAD of them are fetched ahead.
  hodgepodge_follow_cycles :: proc(r, s: []$E, moves: $M)

  // How many items of the sorted `a` go in front of x, given that the first `from` do: a galloping search from there.
  hodgepodge_gallop :: proc(a: []$E, from: int, x: E, call: $P, $KIND: Sort_Kind, $FRONT: Hodgepodge_Front) -> int
  // Perform the insertion sort phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_insertion_sort :: proc(a: []$E, call: $P, $KIND: Sort_Kind)

  // Whether a[:left] and a[left:] interleave enough for a block merge. They are taken in steps of g items, in order of the steps' first items. A step that ends before the other side's step before it has what is left of that step carried past it, and fewer than 1/HODGEPODGE_MERGE_CARRIED of the steps may be. Each side needs two steps.
  hodgepodge_interleaved :: proc(a: []$E, left, g: int, call: $P, $KIND: Sort_Kind) -> bool
  // Perform the is sorted phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_is_sorted :: proc(a: []$E, call: $P, $KIND: Sort_Kind) -> bool

  // Sorts N keys with Batcher's bitonic sorting network, four to a vector. Lanes i and i~J compare at each step, the smaller going first unless i&K. Steps across vectors take lane-wise mins and maxes. Steps within one swap lanes, and each lane keeps the min or the max.
  hodgepodge_lane_network :: proc(keys: ^[$N]u32)
  // Perform the large element sort phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_large_element_sort :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind)
  // Perform the median of cbrt phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_median_of_cbrt :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind) -> (pivot: E, all_equal: bool)
  // Perform the median of nine phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_median_of_nine :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind) -> E

  // Merges the sorted r[:l] with the sorted items after it, each item moving at most once. Chunks of the items after rank among r[:l], FRONT saying which go in front of them, and move by hodgepodge_follow_cycles.
  hodgepodge_merge_after :: proc(r, s: []$E, l: int, call: $P, $KIND: Sort_Kind, $FRONT: Hodgepodge_Front)

  // Merges the sorted items r[:m] into the sorted r[m:] as hodgepodge_merge_after does, from the other end: the last chunk goes first.
  hodgepodge_merge_before :: proc(r, s: []$E, m: int, call: $P, $KIND: Sort_Kind, $FRONT: Hodgepodge_Front)

  // Merges what is left, c[:f], with the next block c[f:], of the other side, until one of them runs out: the merged items go to the front of `c`, and what is left of the other stays at the back. Returns how many items merged and whether what is left is the right side's. The left side's items go before equal items of the right side.
  hodgepodge_merge_fragment :: proc(c, s: []$E, f: int, f_right: bool, call: $P, $KIND: Sort_Kind) -> (merged: int, rest_right: bool)

  // How many merged items of the sorted `ranks` go before place p, and whether the next goes to p. Merged item t goes to ranks[t]+t, and a rank's top bit is a mark.
  hodgepodge_merged_before :: proc(ranks: []$I, p: int) -> (t: int, here: bool)

  // The end of the natural run at `start`: non-descending, or strictly descending and then reversed.
  hodgepodge_natural_run :: proc(a: []$E, start: int, call: $P, $KIND: Sort_Kind) -> int
  // Perform the notes leader phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_notes_leader :: proc(notes: Hodgepodge_Notes, t: int) -> (place: int, fresh: bool)
  // Perform the notes pass phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_notes_pass :: proc(notes: Hodgepodge_Notes, p: int)

  // Sorts segment r of hodgepodge_drop_notes by one permutation: its kept items are in order, and `notes` holds where the others are. The set-aside items sort by their notes and rank among the kept items, and then every item moves at most once.
  hodgepodge_notes_sort :: proc(r, s: []$E, notes: Hodgepodge_Notes, call: $P, $KIND: Sort_Kind)
  // Perform the notes source phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_notes_source :: proc(notes: Hodgepodge_Notes, p: int) -> int

  // Merges `from[:left]` and `from[left:][:right]` into `dest` from both ends at once, where `right` is `left` or `left+1`.
  hodgepodge_parity_merge :: proc(dest, from: []$E, left, right: int, call: $P, $KIND: Sort_Kind)
  // Perform the partial backward merge phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_partial_backward_merge :: proc(a, s: []$E, block: int, call: $P, $KIND: Sort_Kind)
  // Perform the partial forward merge phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_partial_forward_merge :: proc(a, s: []$E, block: int, call: $P, $KIND: Sort_Kind)
  // Perform the partition phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_partition :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind)

  // Merges the natural runs of `a` in the order of Powersort (Munro and Wild, "Nearly-Optimal Mergesorts: Fast, Practical Sorting Methods That Optimally Adapt to Existing Runs", 2018): a boundary between two runs merges before any of higher power. Where no run of HODGEPODGE_RUN_MIN items starts, that many items make an unsorted run, after the lazy runs of Glidesort (Orson Peters, 2023). Unsorted runs merge by joining, and are sorted only when they meet a sorted run, or at the end.
  hodgepodge_power_merge :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind)
  // Perform the quad merge phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_quad_merge :: proc(a, s: []$E, start_block: int, call: $P, $KIND: Sort_Kind) -> int
  // Perform the quad merge block phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_quad_merge_block :: proc(a, s: []$E, block: int, call: $P, $KIND: Sort_Kind)

  // Sorts blocks of 8 and then of 32, reversing descending runs in one go. Returns true when the whole of `a` was one descending run, which is now sorted.
  hodgepodge_quad_swap :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind) -> bool
  // Perform the quad swap merge phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_quad_swap_merge :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind)
  // Perform the quadsort phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_quadsort :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind)

  // An in-place MSD radix sort, the American flag sort of McIlroy, Bostic and McIlroy, "Engineering Radix Sort" (1993). It is unstable, but equal integers are the same bits: the result is exactly what a stable sort gives.
  hodgepodge_radix_sort :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind)

  // How many items of the sorted `a` go in front of x. The search halves the same way whatever the comparisons find.
  hodgepodge_rank :: proc(a: []$E, x: E, call: $P, $KIND: Sort_Kind, $FRONT: Hodgepodge_Front) -> int

  // The place of the t-th merged item, and whether no cycle has passed through it yet, which it now marks.
  hodgepodge_ranks_leader :: proc(moves: Hodgepodge_Ranks, t: int) -> (place: int, fresh: bool)

  // Marks that a cycle has passed through place p, where a merged item sits.
  hodgepodge_ranks_pass :: proc(moves: Hodgepodge_Ranks, p: int)

  // Where the item that goes to place p comes from.
  hodgepodge_ranks_source :: proc(moves: Hodgepodge_Ranks, p: int) -> int
  // Perform the reverse phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_reverse :: proc(a: []$E)
  // Perform the rotate merge phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_rotate_merge :: proc(a, s: []$E, start_block: int, call: $P, $KIND: Sort_Kind)
  // Perform the rotate merge block phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_rotate_merge_block :: proc(a, s: []$E, block, count: int, call: $P, $KIND: Sort_Kind, try_blocks := true)

  // How many of 256 evenly spaced adjacent pairs descend.
  hodgepodge_sample_descents :: proc(a: []$E, call: $P, $KIND: Sort_Kind) -> (descents: int)
  // Perform the sort phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_sort :: proc(data: []$E, call: $P, $KIND: Sort_Kind)

  // Fills `indices` with the order that sorts `data`, then permutes `data` into it.
  hodgepodge_sort_indices :: proc(data: []$E, indices: []int, call: $P, $KIND: Sort_Kind)
  // Perform the sort shared phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_sort_shared :: proc(data: []$E, call: $P, $KIND: Sort_Kind)
  // Perform the sort typed phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_sort_typed :: proc(data: []$E, call: $P, $KIND: Sort_Kind)

  // Whether the points of hodgepodge_sample_descents's sample have fewer than HODGEPODGE_FAR_DESCENTS descents between each other: sorted at large scale, however disordered between neighbours.
  hodgepodge_sorted_at_scale :: proc(a: []$E, call: $P, $KIND: Sort_Kind) -> bool

  // Merges a[:left] and a[left:], whose last and first items are out of order, moving each item at most once where at most 1/HODGEPODGE_SPARSE of the items cross: the k items of each side that belong on the other swap over, and each side's k then merge into the rest of it. Returns false, leaving `a` as it was, where more cross.
  hodgepodge_sparse_merge :: proc(a, s: []$E, left: int, call: $P, $KIND: Sort_Kind) -> bool

  // The block size of hodgepodge_drop_split for a buffer of `buffer` items: three stages fit, the kept items' with HODGEPODGE_DROP_NEW_RUN to spare and the spikes' with one less.
  hodgepodge_split_block :: proc(buffer: int) -> int

  // Moves the items FRONT selects to the front, keeping their order and that of the rest.
  hodgepodge_stable_partition :: proc(a, s: []$E, pivot: E, call: $P, $KIND: Sort_Kind, $FRONT: Hodgepodge_Front) -> (count: int)
  // Perform the tail merge phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_tail_merge :: proc(a, s: []$E, start_block: int, call: $P, $KIND: Sort_Kind)
  // Perform the tail swap phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_tail_swap :: proc(a, s: []$E, call: $P, $KIND: Sort_Kind)
  // Perform the trim four phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_trim_four :: proc(p: []$E, call: $P, $KIND: Sort_Kind)
  // Perform the trinity rotate items phase of the hybrid slice sort. Use the public sort procedure when sorting a complete slice.
  hodgepodge_trinity_rotate_items :: proc(a, s: []$E, left: int)

  // Rotates `a` so that `a[left:]` comes before `a[:left]`. A rotation only moves items: element types of one size and alignment share one body, through words of that alignment as in hodgepodge_sort_shared.
  hodgepodge_trinity_rotation :: proc(a, s: []$E, left: int)

  // Fills `ranks` with how many bits of `words` are set before each word, and returns how many are set in all.
  hodgepodge_word_ranks :: proc(ranks: []int, words: []u64) -> (count: int)

  // The bytes of s[1:] as items of I: s[0] holds the item that starts a cycle.
  hodgepodge_words :: proc(s: []$E, $I: typeid) -> []I

  // Converts slice into a dynamic array without cloning or allocating memory
  into_dynamic :: proc(a: $T/[]$E) -> [dynamic]E
  // Test whether the collection contains no entries. This is independent of allocated capacity.
  is_empty :: proc(a: $T/[]$E) -> bool
  // Test whether the input is sorted under the rules of `slice`.
  is_sorted :: proc(array: $T/[]$E) -> bool where ORD(E)
  // Test whether the input is sorted by under the rules of `slice`. Returns `hodgepodge_is_sorted(([]E)(array), less, .Less)`.
  is_sorted_by :: proc(array: $T/[]$E, less: proc(i, j: E) -> bool) -> bool
  // Test whether the input is sorted by key under the rules of `slice`. Returns `hodgepodge_is_sorted(([]E)(array), key, .Key)`.
  is_sorted_by_key :: proc(array: $T/[]$E, key: proc(E) -> $K) -> bool where ORD(K)
  // Test whether the input is sorted cmp under the rules of `slice`. Returns `hodgepodge_is_sorted(([]E)(array), cmp, .Cmp)`.
  is_sorted_cmp :: proc(array: $T/[]$E, cmp: proc(i, j: E) -> Ordering) -> bool
  // Access an endpoint of the sequence without removing the element. Check for an empty input first.
  last :: proc(array: $T/[]$E) -> E
  // Obtain a pointer into the slice at the indicated end. The pointer depends on the lifetime of the backing storage.
  last_ptr :: proc(array: $T/[]$E) -> ^E
  // Return the current element count. Allocated capacity can be larger than the logical length.
  length :: proc(a: $T/[]$E) -> int

  // Searches the given slice for the given element in O(n) time.
  linear_search :: proc(array: $A/[]$T, key: T) -> (index: int, found: bool)

  // Searches the given slice for the first element satisfying predicate `f` in O(n) time.
  linear_search_proc :: proc(array: $A/[]$T, f: proc(T) -> bool) -> (index: int, found: bool)

  // Searches the given slice for the given element in O(n) time, starting from the slice end.
  linear_search_reverse :: proc(array: $A/[]$T, key: T) -> (index: int, found: bool)

  // Searches the given slice for the last element satisfying predicate `f` in O(n) time, starting from the slice end.
  linear_search_reverse_proc :: proc(array: $A/[]$T, f: proc(T) -> bool) -> (index: int, found: bool)
  // Collect keys, values or entries from the map. Do not assume that map iteration has a stable order.
  map_entries :: proc(m: $M/map[$K]$V, allocator := context.allocator, loc := #caller_location) -> (entries: []Map_Entry(K, V), err: runtime.Allocator_Error)
  // Collect keys, values or entries from the map. Do not assume that map iteration has a stable order.
  map_entry_infos :: proc(m: $M/map[$K]$V, allocator := context.allocator, loc := #caller_location) -> (entries: []Map_Entry_Info(K, V), err: runtime.Allocator_Error)
  // Collect keys, values or entries from the map. Do not assume that map iteration has a stable order.
  map_keys :: proc(m: $M/map[$K]$V, allocator := context.allocator, loc := #caller_location) -> (keys: []K, err: runtime.Allocator_Error)
  // Collect keys, values or entries from the map. Do not assume that map iteration has a stable order.
  map_values :: proc(m: $M/map[$K]$V, allocator := context.allocator, loc := #caller_location) -> (values: []V, err: runtime.Allocator_Error)
  // Mapper for `slice`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/slice.odin#L577)
  mapper :: proc(s: $S/[]$U, f: proc(U) -> $V, allocator := context.allocator, loc := #caller_location) -> (r: []V, err: runtime.Allocator_Error)
  // Select the smallest or largest input respectively using the element ordering.
  max :: proc(s: $S/[]$T) -> (res: T, ok: bool) where intrinsics.type_is_ordered(T)

  // Find the index of the (first) maximum element in a slice.
  max_index :: proc(s: $S/[]$T) -> (max_index: int, ok: bool) where intrinsics.type_is_ordered(T)
  // Select the smallest or largest input respectively using the element ordering.
  min :: proc(s: $S/[]$T) -> (res: T, ok: bool) where intrinsics.type_is_ordered(T)

  // Find the index of the (first) minimum element in a slice.
  min_index :: proc(s: $S/[]$T) -> (min_index: int, ok: bool) where intrinsics.type_is_ordered(T)
  // Find both extreme values in a single pass over the supplied elements.
  min_max :: proc(s: $S/[]$T) -> (min, max: T, ok: bool) where intrinsics.type_is_ordered(T)
  // Return true if the predicate fails for every element, including when the slice is empty.
  none_of :: proc(s: $S/[]$T, value: T) -> bool where intrinsics.type_is_comparable(T)
  // Return true if the predicate fails for every element, including when the slice is empty.
  none_of_proc :: proc(s: $S/[]$T, f: proc(T) -> bool) -> bool

  // Permute a slice in-place.
  permute :: proc(iter: ^Permutation_Iterator($T)) -> (ok: bool)

  // return the prefix length common between slices `a` and `b`.
  prefix_length :: proc(a, b: $T/[]$E) -> (n: int) where intrinsics.type_is_comparable(E)
  // Returns `([^]T)(p)[x:]`.
  ptr_add :: proc(p: $P/^$T, x: int) -> ^T
  // Pointer rotate for `slice`. Usage: `slice.ptr_rotate(left, mid, right)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/ptr.odin#L71)
  ptr_rotate :: proc(left: int, mid: ^$T, right: int)
  // Returns `([^]T)(p)[-x:]`.
  ptr_sub :: proc(p: $P/^$T, x: int) -> ^T
  // Pointer swap non overlapping for `slice`. Usage: `slice.ptr_swap_non_overlapping(x, y, len)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/ptr.odin#L13)
  ptr_swap_non_overlapping :: proc(x, y: rawptr, len: int)
  // Pointer swap overlapping for `slice`. Usage: `slice.ptr_swap_overlapping(x, y, len)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/ptr.odin#L47)
  ptr_swap_overlapping :: proc(x, y: rawptr, len: int)
  // Fold the input into an accumulator in forward or reverse order. The direction matters for noncommutative operations.
  reduce :: proc(s: $S/[]$U, initializer: $V, f: proc(V, U) -> V) -> V
  // Fold the input into an accumulator in forward or reverse order. The direction matters for noncommutative operations.
  reduce_reverse :: proc(s: $S/[]$U, initializer: $V, f: proc(V, U) -> V) -> V

  // Turn a slice of one type, into a slice of another type.
  reinterpret :: proc($T: typeid/[]$U, s: []$V) -> []U
  // Build a sequence by repeating the supplied input the specified number of times.
  repeat :: proc(s: $S/[]$U, count: int, allocator := context.allocator, loc := #caller_location) -> (b: S, err: runtime.Allocator_Error)

  // 'retain_slice' keeps the elements of `s` whose value in `keep` is true, in order, and drops the rest. `keep` must be as long as `s`. The procedure modifies the slice in-place and returns the modified slice.
  retain_slice :: proc(s: $S/[]$T, keep: []bool, loc := #caller_location) -> S

  // 'retain_soa' keeps the elements of the #soa slice `s` whose value in `keep` is true, in order, and drops the rest. `keep` must be as long as `s`. The procedure modifies the slice in-place and returns the modified slice.
  retain_soa :: proc(s: $S/#soa[]$T, keep: []bool, loc := #caller_location) -> S
  // Reverse the order of the elements, exchanging the first with the last and so on.
  reverse :: proc(array: $T/[]$E)
  // Reorder the slice in descending order using the corresponding value or key comparison.
  reverse_sort :: proc(data: $T/[]$E)

  // `cmp` must be a strict weak order. In particular `cmp(x, x)` must return `.Equal`. With any other `cmp`, the result is a permutation of `data` in no particular order.
  reverse_sort_by_cmp_constant :: proc(data: $T/[]$E, $cmp: proc(i, j: E) -> Ordering)

  // reverse_sort_by_cmp_runtime and reverse_sort_by_cmp_constant are the forms of reverse_sort_by_cmp. `cmp` must be a strict weak order. In particular `cmp(x, x)` must return `.Equal`. With any other `cmp`, the result is a permutation of `data` in no particular order.
  reverse_sort_by_cmp_runtime :: proc(data: $T/[]$E, cmp: proc(i, j: E) -> Ordering)

  // `less` must be a strict weak order. In particular `less(x, x)` must be `false`: use `<`, never `<=`. With any other `less`, the result is a permutation of `data` in no particular order.
  reverse_sort_by_constant :: proc(data: $T/[]$E, $less: proc(i, j: E) -> bool)
  // Reorder the slice in descending order using the corresponding value or key comparison.
  reverse_sort_by_key :: proc(data: $T/[]$E, key: proc(E) -> $K)

  // reverse_sort_by_runtime and reverse_sort_by_constant are the forms of reverse_sort_by. `less` must be a strict weak order. In particular `less(x, x)` must be `false`: use `<`, never `<=`. With any other `less`, the result is a permutation of `data` in no particular order.
  reverse_sort_by_runtime :: proc(data: $T/[]$E, less: proc(i, j: E) -> bool)
  // Shift the sequence circularly by the requested distance. Elements leaving one end return at the opposite end.
  rotate_left :: proc(array: $T/[]$E, mid: int)
  // Shift the sequence circularly by the requested distance. Elements leaving one end return at the opposite end.
  rotate_right :: proc(array: $T/[]$E, k: int)
  // Scanner for `slice`. The allocator determines the lifetime of the returned storage. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/slice.odin#L641)
  scanner :: proc(s: $S/[]$U, initializer: $V, f: proc(V, U) -> V, allocator := context.allocator, loc := #caller_location) -> (res: []V, err: runtime.Allocator_Error)
  // Compare the operands for equality. For sequences the length and order of the elements matter.
  simple_equal :: proc(a, b: $T/[]$E) -> bool where intrinsics.type_is_simple_compare(E)

  // Gets the byte size of the backing data
  size :: proc(a: $T/[]$E) -> int

  // sort sorts a slice Equal elements keep their original order
  sort :: proc(data: $T/[]$E)

  // `cmp` must be a strict weak order. In particular `cmp(x, x)` must return `.Equal`. With any other `cmp`, the result is a permutation of `data` in no particular order.
  sort_by_cmp_constant :: proc(data: $T/[]$E, $cmp: proc(i, j: E) -> Ordering)

  // sort_by_cmp_runtime and sort_by_cmp_constant are the forms of sort_by_cmp. `cmp` must be a strict weak order. In particular `cmp(x, x)` must return `.Equal`. With any other `cmp`, the result is a permutation of `data` in no particular order.
  sort_by_cmp_runtime :: proc(data: $T/[]$E, cmp: proc(i, j: E) -> Ordering)

  // `cmp` must be a strict weak order. In particular `cmp(x, x, user_data)` must return `.Equal`. With any other `cmp`, the result is a permutation of `data` in no particular order.
  sort_by_cmp_with_data :: proc(data: $T/[]$E, cmp: proc(i, j: E, user_data: rawptr) -> Ordering, user_data: rawptr)

  // `less` must be a strict weak order. In particular `less(x, x)` must be `false`: use `<`, never `<=`. With any other `less`, the result is a permutation of `data` in no particular order.
  sort_by_constant :: proc(data: $T/[]$E, $less: proc(i, j: E) -> bool)

  // `cmp` must be a strict weak order. In particular `cmp(&x, &x, user_data)` must return `.Equal`. With any other `cmp`, the result is a permutation of `data` in no particular order.
  sort_by_generic_cmp :: proc(data: $T/[]$E, cmp: Generic_Cmp, user_data: rawptr)
  // Sort by indices allocate for `slice`. Requires `len(data) == len(indices)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/sort.odin#L38)
  sort_by_indices_allocate :: proc(data: $T/[]$E, indices: []int, allocator := context.allocator, loc := #caller_location) -> (sorted: T)
  // Sort by indices overwrite for `slice`. Requires `len(data) == len(indices)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/sort.odin#L53)
  sort_by_indices_overwrite :: proc(data: $T/[]$E, indices: []int)
  // Sort the slice in place by the ordered value returned by `key`. Use `reverse_sort_by_key` for descending order.
  sort_by_key :: proc(data: $T/[]$E, key: proc(E) -> $K)

  // sort_by_runtime and sort_by_constant are the forms of sort_by. `less` must be a strict weak order. In particular `less(x, x)` must be `false`: use `<`, never `<=`. With any other `less`, the result is a permutation of `data` in no particular order.
  sort_by_runtime :: proc(data: $T/[]$E, less: proc(i, j: E) -> bool)

  // `less` must be a strict weak order. In particular `less(x, x, user_data)` must be `false`: use `<`, never `<=`. With any other `less`, the result is a permutation of `data` in no particular order.
  sort_by_with_data :: proc(data: $T/[]$E, less: proc(i, j: E, user_data: rawptr) -> bool, user_data: rawptr)

  // sort_by_with_indices sorts a slice with a given procedure to test whether two values are ordered "i < j", and returns a slice of the original indices Equal elements keep their original order `less` must be a strict weak order. In particular `less(x, x)` must be `false`: use `<`, never `<=`. With any other `less`, the result is a permutation of `data` in no particular order.
  sort_by_with_indices :: proc(data: $T/[]$E, less: proc(i, j: E) -> bool, allocator := context.allocator, loc := #caller_location) -> (indices : []int)

  // `less` must be a strict weak order. In particular `less(x, x, user_data)` must be `false`: use `<`, never `<=`. With any other `less`, the result is a permutation of `data` in no particular order.
  sort_by_with_indices_with_data :: proc(data: $T/[]$E, less: proc(i, j: E, user_data: rawptr) -> bool, user_data: rawptr, allocator := context.allocator, loc := #caller_location) -> (indices : []int)
  // Sort from permutation indices for `slice`. Requires `len(data) == len(indices)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/sort.odin#L61)
  sort_from_permutation_indices :: proc(data: $T/[]$E, indices: []int)

  // sort_with_indices sorts a slice and returns a slice of the original indices Equal elements keep their original order
  sort_with_indices :: proc(data: $T/[]$E, allocator := context.allocator, loc := #caller_location) -> (indices: []int) where ORD(E)
  // Returns `array[:index], array[index:]`.
  split_at :: proc(array: $T/[]$E, index: int) -> (a, b: T)
  // Returns `array[0], array[1:]`.
  split_first :: proc(array: $T/[]$E) -> (first: E, rest: T)
  // Split last for `slice`. Usage: `slice.split_last(array)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/slice.odin#L523)
  split_last :: proc(array: $T/[]$E) -> (rest: T, last: E)

  // return the suffix length common between slices `a` and `b`.
  suffix_length :: proc(a, b: $T/[]$E) -> (n: int) where intrinsics.type_is_comparable(E)
  // Exchange two values in place without creating a second collection.
  swap :: proc(array: $T/[]$E, a, b: int)
  // Swap between for `slice`. Usage: `slice.swap_between(a, b)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/slice.odin#L106)
  swap_between :: proc(a, b: $T/[]$E)
  // Swap with slice for `slice`. [Source](https://github.com/odin-lang/Odin/blob/master/core/slice/slice.odin#L440)
  swap_with_slice :: proc(a, b: $T/[]$E, loc := #caller_location)

  // Turn a slice into a byte slice.
  to_bytes :: proc(s: []$T) -> []byte

  // Turns a byte slice into a type.
  to_type :: proc(buf: []u8, $T: typeid) -> (T, bool)

  // 'unique' replaces consecutive runs of equal elements with a single copy. The procedures modifies the slice in-place and returns the modified slice.
  unique :: proc(s: $S/[]$T) -> S where intrinsics.type_is_comparable(T)

  // 'unique_proc' replaces consecutive runs of equal elements with a single copy using a comparison procedure The procedures modifies the slice in-place and returns the modified slice.
  unique_proc :: proc(s: $S/[]$T, eq: proc(T, T) -> bool) -> S
  // Replace each slice element with the zero value of its type.
  zero :: proc(array: $T/[]$E)
