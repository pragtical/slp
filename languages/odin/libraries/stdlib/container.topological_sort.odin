import "core:container/topological_sort"

// Use `import "core:container/topological_sort"` for topological sort support. The module provides `add_dependency`, `add_key`, `destroy` and `init`.
package container_topological_sort
  // Add dependency for `container.topological_sort`. When `key == dependency`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/topological_sort/topological_sort.odin#L48)
  add_dependency :: proc(sorter: ^$S/Sorter($K), key, dependency: K) -> bool
  // Add key for `container.topological_sort`. When `key in sorter.relations`, returns `false`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/topological_sort/topological_sort.odin#L40)
  add_key :: proc(sorter: ^$S/Sorter($K), key: K) -> bool
  // Release the resources held by this instance. Outstanding references to its internal storage become invalid.
  destroy :: proc(sorter: ^$S/Sorter($K))
  // Init for `container.topological_sort`. Updates `sorter.dependents_allocator` and `sorter.relations`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/topological_sort/topological_sort.odin#L28)
  init :: proc(sorter: ^$S/Sorter($K))
  // Sort for `container.topological_sort`. Usage: `container_topological_sort.sort(sorter)`. [Source](https://github.com/odin-lang/Odin/blob/master/core/container/topological_sort/topological_sort.odin#L73)
  sort :: proc(sorter: ^$S/Sorter($K)) -> (sorted, cycled: [dynamic]K)
