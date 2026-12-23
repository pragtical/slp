use std::alloc::AllocatorClone;

/// Marks a type’s Clone implementation as sound with regard to Allocator equivalence. Implementors must ensure that, upon cloning, the two allocators are equivalent (i.e. it is possible to free memory with one that was allocated with the other). Further, mutable accesses such as moving or dropping the allocator must not invalidate its currently allocated blocks at least so long as clones exist.
impl AllocatorClone {

}
