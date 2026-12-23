use sort;

// Import `sort` to use these exported functions.
export namespace sort {

  // Determines the index that 'elem' should be inserted into sorted slice 'in'.
  // If 'elem' already appears in the slice, inserting to the returned index will
  // insert immediately before the first occurance.
  export fn lbisect(in: []const opaque, sz: size, elem: const *opaque, cmp: *cmpfunc) size;

  // Determines the index that 'elem' should be inserted into sorted slice 'in'.
  // If 'elem' already appears in the slice, inserting to the returned index will
  // insert immediately after the last occurance.
  export fn rbisect(in: []const opaque, sz: size, elem: const *opaque, cmp: *cmpfunc) size;

  // Performs a binary search over a sorted slice. If the key is found, index of
  // the matching item in the slice is returned. Otherwise, void is returned.
  //
  // The `cmpfunc` is called with the key in the first parameter, and the slice
  // member currently under consideration in the second parameter. It is not
  // necessary for the key to have the same type as the slice members provided
  // that the cmpfunc accounts for this.
  export fn search(in: []const opaque, sz: size, key: const *opaque, cmp: *cmpfunc) (size | void);

  // Shuffles a slice using `math::random::` to provide pseudo-randomness.
  export fn shuffle(items: []opaque, itemsz: size, rand: *random::random) void;

  // Sorts a slice of items. This function provides a stable sort - relative order
  // of equal elements is preserved.
  //
  // In the event that `sort` returns nomem, the input is unchanged.
  export fn sort(items: []opaque, itemsz: size, cmp: *cmpfunc) (void | nomem);

  // Sorts a slice of items in place. This function provides a stable sort -
  // relative order of equal elements is preserved.
  //
  // The list is sorted in place, with no additional allocations. This is
  // inefficient for large lists (see `sort`), but has the advantage of never
  // returning nomem.
  export fn inplace(items: []opaque, itemsz: size, cmp: *cmpfunc) void;

  // Checks if all of the items in a slice are sorted.
  export fn sorted(items: []opaque, itemsz: size, cmp: *cmpfunc) bool;

}
