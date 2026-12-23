/// Use `ReadClock(in uint scope)` to obtain `u64`.
u64 ReadClock(in uint scope);

/// Use `RawBufferLoad(in u64 addr)` to obtain `T`.
T RawBufferLoad(in u64 addr);

/// Use `RawBufferLoad(in u64 addr, in uint alignment)` to obtain `T`.
T RawBufferLoad(in u64 addr, in uint alignment);

/// Use `RawBufferStore(in u64 addr, in T value)` for its side effects.
void RawBufferStore(in u64 addr, in T value);

/// Use `RawBufferStore(in u64 addr, in T value, in uint alignment)` for its side effects.
void RawBufferStore(in u64 addr, in T value, in uint alignment);

/// Use `ext_execution_mode(in uint mode, ...)` for its side effects.
void ext_execution_mode(in uint mode, ...);

/// Use `ext_execution_mode_id(in uint mode, ...)` for its side effects.
void ext_execution_mode_id(in uint mode, ...);

/// Use `static_pointer_cast(in VkBufferPointer ptr)` to obtain `T2`. The result matches argument 2.
T2 static_pointer_cast(in VkBufferPointer ptr);

/// Use `reinterpret_pointer_cast(in VkBufferPointer ptr)` to obtain `T2`. The result matches argument 2.
T2 reinterpret_pointer_cast(in VkBufferPointer ptr);
