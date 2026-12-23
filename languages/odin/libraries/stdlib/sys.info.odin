import "core:sys/info"

// Use `import "core:sys/info"` for info support. The module provides `cpu_core_count`, `cpu_features`, `cpu_name` and `destroy_os_version`.
package sysinfo

  // Retrieves the number of physical and logical CPU cores
  cpu_core_count :: proc() -> (physical: int, logical: int, ok: bool)

  // Returns CPU features where available
  cpu_features :: proc() -> (features: CPU_Features)

  // Returns the CPU's name
  cpu_name :: proc() -> (name: string)

  // Releases an `OS_Version`'s strings
  destroy_os_version :: proc(version: OS_Version, allocator: runtime.Allocator)

  // Iterates over GPU adapters
  iterate_gpus :: proc(it: ^GPU_Iterator, minimum_vram := i64(256 * 1024 * 1024)) -> (gpu: GPU, index: int, ok: bool)

  // Retrieves OS version information
  os_version :: proc(allocator: runtime.Allocator, loc := #caller_location) -> (res: OS_Version, ok: bool)

  // Retrieves RAM statistics
  ram_stats :: proc() -> (total_ram, free_ram, total_swap, free_swap: i64, ok: bool)
