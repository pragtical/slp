// Package atomic provides low-level atomic memory primitives useful for implementing synchronization algorithms.
package atomic // import "sync/atomic"

// SwapInt32 atomically stores new into *addr and returns the previous *addr value. Consider using the more ergonomic and less error-prone [Int32.Swap] instead.
func SwapInt32(addr *int32, new int32) (old int32)

// SwapUint32 atomically stores new into *addr and returns the previous *addr value. Consider using the more ergonomic and less error-prone [Uint32.Swap] instead.
func SwapUint32(addr *uint32, new uint32) (old uint32)

// SwapUintptr atomically stores new into *addr and returns the previous *addr value. Consider using the more ergonomic and less error-prone [Uintptr.Swap] instead.
func SwapUintptr(addr *uintptr, new uintptr) (old uintptr)

// SwapPointer atomically stores new into *addr and returns the previous *addr value. Consider using the more ergonomic and less error-prone [Pointer.Swap] instead.
func SwapPointer(addr *unsafe.Pointer, new unsafe.Pointer) (old unsafe.Pointer)

// CompareAndSwapInt32 executes the compare-and-swap operation for an int32 value. Consider using the more ergonomic and less error-prone [Int32.CompareAndSwap] instead.
func CompareAndSwapInt32(addr *int32, old, new int32) (swapped bool)

// CompareAndSwapUint32 executes the compare-and-swap operation for a uint32 value. Consider using the more ergonomic and less error-prone [Uint32.CompareAndSwap] instead.
func CompareAndSwapUint32(addr *uint32, old, new uint32) (swapped bool)

// CompareAndSwapUintptr executes the compare-and-swap operation for a uintptr value. Consider using the more ergonomic and less error-prone [Uintptr.CompareAndSwap] instead.
func CompareAndSwapUintptr(addr *uintptr, old, new uintptr) (swapped bool)

// CompareAndSwapPointer executes the compare-and-swap operation for a unsafe.Pointer value. Consider using the more ergonomic and less error-prone [Pointer.CompareAndSwap] instead.
func CompareAndSwapPointer(addr *unsafe.Pointer, old, new unsafe.Pointer) (swapped bool)

// AddInt32 atomically adds delta to *addr and returns the new value. Consider using the more ergonomic and less error-prone [Int32.Add] instead.
func AddInt32(addr *int32, delta int32) (new int32)

// AddUint32 atomically adds delta to *addr and returns the new value. To subtract a signed positive constant value c from x, do AddUint32(&x, ^uint32(c-1)). In particular, to decrement x, do AddUint32(&x, ^uint32(0)). Consider using the more ergonomic and less error-prone [Uint32.Add] instead.
func AddUint32(addr *uint32, delta uint32) (new uint32)

// AddUintptr atomically adds delta to *addr and returns the new value. Consider using the more ergonomic and less error-prone [Uintptr.Add] instead.
func AddUintptr(addr *uintptr, delta uintptr) (new uintptr)

// AndInt32 atomically performs a bitwise AND operation on *addr using the bitmask provided as mask and returns the old value. Consider using the more ergonomic and less error-prone [Int32.And] instead.
func AndInt32(addr *int32, mask int32) (old int32)

// AndUint32 atomically performs a bitwise AND operation on *addr using the bitmask provided as mask and returns the old value. Consider using the more ergonomic and less error-prone [Uint32.And] instead.
func AndUint32(addr *uint32, mask uint32) (old uint32)

// AndUintptr atomically performs a bitwise AND operation on *addr using the bitmask provided as mask and returns the old value. Consider using the more ergonomic and less error-prone [Uintptr.And] instead.
func AndUintptr(addr *uintptr, mask uintptr) (old uintptr)

// OrInt32 atomically performs a bitwise OR operation on *addr using the bitmask provided as mask and returns the old value. Consider using the more ergonomic and less error-prone [Int32.Or] instead.
func OrInt32(addr *int32, mask int32) (old int32)

// OrUint32 atomically performs a bitwise OR operation on *addr using the bitmask provided as mask and returns the old value. Consider using the more ergonomic and less error-prone [Uint32.Or] instead.
func OrUint32(addr *uint32, mask uint32) (old uint32)

// OrUintptr atomically performs a bitwise OR operation on *addr using the bitmask provided as mask and returns the old value. Consider using the more ergonomic and less error-prone [Uintptr.Or] instead.
func OrUintptr(addr *uintptr, mask uintptr) (old uintptr)

// LoadInt32 atomically loads *addr. Consider using the more ergonomic and less error-prone [Int32.Load] instead.
func LoadInt32(addr *int32) (val int32)

// LoadUint32 atomically loads *addr. Consider using the more ergonomic and less error-prone [Uint32.Load] instead.
func LoadUint32(addr *uint32) (val uint32)

// LoadUintptr atomically loads *addr. Consider using the more ergonomic and less error-prone [Uintptr.Load] instead.
func LoadUintptr(addr *uintptr) (val uintptr)

// LoadPointer atomically loads *addr. Consider using the more ergonomic and less error-prone [Pointer.Load] instead.
func LoadPointer(addr *unsafe.Pointer) (val unsafe.Pointer)

// StoreInt32 atomically stores val into *addr. Consider using the more ergonomic and less error-prone [Int32.Store] instead.
func StoreInt32(addr *int32, val int32)

// StoreUint32 atomically stores val into *addr. Consider using the more ergonomic and less error-prone [Uint32.Store] instead.
func StoreUint32(addr *uint32, val uint32)

// StoreUintptr atomically stores val into *addr. Consider using the more ergonomic and less error-prone [Uintptr.Store] instead.
func StoreUintptr(addr *uintptr, val uintptr)

// StorePointer atomically stores val into *addr. Consider using the more ergonomic and less error-prone [Pointer.Store] instead.
func StorePointer(addr *unsafe.Pointer, val unsafe.Pointer)

// SwapInt64 atomically stores new into *addr and returns the previous *addr value. Consider using the more ergonomic and less error-prone [Int64.Swap] instead (particularly if you target 32-bit platforms; see the bugs section).
func SwapInt64(addr *int64, new int64) (old int64)

// SwapUint64 atomically stores new into *addr and returns the previous *addr value. Consider using the more ergonomic and less error-prone [Uint64.Swap] instead (particularly if you target 32-bit platforms; see the bugs section).
func SwapUint64(addr *uint64, new uint64) (old uint64)

// CompareAndSwapInt64 executes the compare-and-swap operation for an int64 value. Consider using the more ergonomic and less error-prone [Int64.CompareAndSwap] instead (particularly if you target 32-bit platforms; see the bugs section).
func CompareAndSwapInt64(addr *int64, old, new int64) (swapped bool)

// CompareAndSwapUint64 executes the compare-and-swap operation for a uint64 value. Consider using the more ergonomic and less error-prone [Uint64.CompareAndSwap] instead (particularly if you target 32-bit platforms; see the bugs section).
func CompareAndSwapUint64(addr *uint64, old, new uint64) (swapped bool)

// AddInt64 atomically adds delta to *addr and returns the new value. Consider using the more ergonomic and less error-prone [Int64.Add] instead (particularly if you target 32-bit platforms; see the bugs section).
func AddInt64(addr *int64, delta int64) (new int64)

// AddUint64 atomically adds delta to *addr and returns the new value. To subtract a signed positive constant value c from x, do AddUint64(&x, ^uint64(c-1)). In particular, to decrement x, do AddUint64(&x, ^uint64(0)). Consider using the more ergonomic and less error-prone [Uint64.Add] instead (particularly if you target 32-bit platforms; see the bugs section).
func AddUint64(addr *uint64, delta uint64) (new uint64)

// AndInt64 atomically performs a bitwise AND operation on *addr using the bitmask provided as mask and returns the old value. Consider using the more ergonomic and less error-prone [Int64.And] instead.
func AndInt64(addr *int64, mask int64) (old int64)

// AndUint64 atomically performs a bitwise AND operation on *addr using the bitmask provided as mask and returns the old. Consider using the more ergonomic and less error-prone [Uint64.And] instead.
func AndUint64(addr *uint64, mask uint64) (old uint64)

// OrInt64 atomically performs a bitwise OR operation on *addr using the bitmask provided as mask and returns the old value. Consider using the more ergonomic and less error-prone [Int64.Or] instead.
func OrInt64(addr *int64, mask int64) (old int64)

// OrUint64 atomically performs a bitwise OR operation on *addr using the bitmask provided as mask and returns the old value. Consider using the more ergonomic and less error-prone [Uint64.Or] instead.
func OrUint64(addr *uint64, mask uint64) (old uint64)

// LoadInt64 atomically loads *addr. Consider using the more ergonomic and less error-prone [Int64.Load] instead (particularly if you target 32-bit platforms; see the bugs section).
func LoadInt64(addr *int64) (val int64)

// LoadUint64 atomically loads *addr. Consider using the more ergonomic and less error-prone [Uint64.Load] instead (particularly if you target 32-bit platforms; see the bugs section).
func LoadUint64(addr *uint64) (val uint64)

// StoreInt64 atomically stores val into *addr. Consider using the more ergonomic and less error-prone [Int64.Store] instead (particularly if you target 32-bit platforms; see the bugs section).
func StoreInt64(addr *int64, val int64)

// StoreUint64 atomically stores val into *addr. Consider using the more ergonomic and less error-prone [Uint64.Store] instead (particularly if you target 32-bit platforms; see the bugs section).
func StoreUint64(addr *uint64, val uint64)

// A Bool is an atomic boolean value. The zero value is false.
type Bool struct{}

  // Load atomically loads and returns the value stored in x.
  func (v Bool) Load() bool

  // Store atomically stores val into x.
  func (v Bool) Store(val bool)

  // Swap atomically stores new into x and returns the previous value.
  func (v Bool) Swap(new bool) (old bool)

  // CompareAndSwap executes the compare-and-swap operation for the boolean value x.
  func (v Bool) CompareAndSwap(old, new bool) (swapped bool)

// A Pointer is an atomic pointer of type *T. The zero value is a nil *T.
type Pointer struct{}

  // Load atomically loads and returns the value stored in x.
  func (v Pointer) Load() *T

  // Store atomically stores val into x.
  func (v Pointer) Store(val *T)

  // Swap atomically stores new into x and returns the previous value.
  func (v Pointer) Swap(new *T) (old *T)

  // CompareAndSwap executes the compare-and-swap operation for x.
  func (v Pointer) CompareAndSwap(old, new *T) (swapped bool)

// An Int32 is an atomic int32. The zero value is zero.
type Int32 struct{}

  // Load atomically loads and returns the value stored in x.
  func (v Int32) Load() int32

  // Store atomically stores val into x.
  func (v Int32) Store(val int32)

  // Swap atomically stores new into x and returns the previous value.
  func (v Int32) Swap(new int32) (old int32)

  // CompareAndSwap executes the compare-and-swap operation for x.
  func (v Int32) CompareAndSwap(old, new int32) (swapped bool)

  // Add atomically adds delta to x and returns the new value.
  func (v Int32) Add(delta int32) (new int32)

  // And atomically performs a bitwise AND operation on x using the bitmask provided as mask and returns the old value.
  func (v Int32) And(mask int32) (old int32)

  // Or atomically performs a bitwise OR operation on x using the bitmask provided as mask and returns the old value.
  func (v Int32) Or(mask int32) (old int32)

// An Int64 is an atomic int64. The zero value is zero.
type Int64 struct{}

  // Load atomically loads and returns the value stored in x.
  func (v Int64) Load() int64

  // Store atomically stores val into x.
  func (v Int64) Store(val int64)

  // Swap atomically stores new into x and returns the previous value.
  func (v Int64) Swap(new int64) (old int64)

  // CompareAndSwap executes the compare-and-swap operation for x.
  func (v Int64) CompareAndSwap(old, new int64) (swapped bool)

  // Add atomically adds delta to x and returns the new value.
  func (v Int64) Add(delta int64) (new int64)

  // And atomically performs a bitwise AND operation on x using the bitmask provided as mask and returns the old value.
  func (v Int64) And(mask int64) (old int64)

  // Or atomically performs a bitwise OR operation on x using the bitmask provided as mask and returns the old value.
  func (v Int64) Or(mask int64) (old int64)

// A Uint32 is an atomic uint32. The zero value is zero.
type Uint32 struct{}

  // Load atomically loads and returns the value stored in x.
  func (v Uint32) Load() uint32

  // Store atomically stores val into x.
  func (v Uint32) Store(val uint32)

  // Swap atomically stores new into x and returns the previous value.
  func (v Uint32) Swap(new uint32) (old uint32)

  // CompareAndSwap executes the compare-and-swap operation for x.
  func (v Uint32) CompareAndSwap(old, new uint32) (swapped bool)

  // Add atomically adds delta to x and returns the new value.
  func (v Uint32) Add(delta uint32) (new uint32)

  // And atomically performs a bitwise AND operation on x using the bitmask provided as mask and returns the old value.
  func (v Uint32) And(mask uint32) (old uint32)

  // Or atomically performs a bitwise OR operation on x using the bitmask provided as mask and returns the old value.
  func (v Uint32) Or(mask uint32) (old uint32)

// A Uint64 is an atomic uint64. The zero value is zero.
type Uint64 struct{}

  // Load atomically loads and returns the value stored in x.
  func (v Uint64) Load() uint64

  // Store atomically stores val into x.
  func (v Uint64) Store(val uint64)

  // Swap atomically stores new into x and returns the previous value.
  func (v Uint64) Swap(new uint64) (old uint64)

  // CompareAndSwap executes the compare-and-swap operation for x.
  func (v Uint64) CompareAndSwap(old, new uint64) (swapped bool)

  // Add atomically adds delta to x and returns the new value.
  func (v Uint64) Add(delta uint64) (new uint64)

  // And atomically performs a bitwise AND operation on x using the bitmask provided as mask and returns the old value.
  func (v Uint64) And(mask uint64) (old uint64)

  // Or atomically performs a bitwise OR operation on x using the bitmask provided as mask and returns the old value.
  func (v Uint64) Or(mask uint64) (old uint64)

// A Uintptr is an atomic uintptr. The zero value is zero.
type Uintptr struct{}

  // Load atomically loads and returns the value stored in x.
  func (v Uintptr) Load() uintptr

  // Store atomically stores val into x.
  func (v Uintptr) Store(val uintptr)

  // Swap atomically stores new into x and returns the previous value.
  func (v Uintptr) Swap(new uintptr) (old uintptr)

  // CompareAndSwap executes the compare-and-swap operation for x.
  func (v Uintptr) CompareAndSwap(old, new uintptr) (swapped bool)

  // Add atomically adds delta to x and returns the new value.
  func (v Uintptr) Add(delta uintptr) (new uintptr)

  // And atomically performs a bitwise AND operation on x using the bitmask provided as mask and returns the old value.
  func (v Uintptr) And(mask uintptr) (old uintptr)

  // Or atomically performs a bitwise OR operation on x using the bitmask provided as mask and returns the old value.
  func (v Uintptr) Or(mask uintptr) (old uintptr)

// A Value provides an atomic load and store of a consistently typed value. The zero value for a Value returns nil from [Value.Load]. Once [Value.Store] has been called, a Value must not be copied.
type Value struct{}

  // Load returns the value set by the most recent Store. It returns nil if there has been no call to Store for this Value.
  func (v Value) Load() (val any)

  // Store sets the value of the [Value] v to val. All calls to Store for a given Value must use values of the same concrete type. Store of an inconsistent type panics, as does Store(nil).
  func (v Value) Store(val any)

  // Swap stores new into Value and returns the previous value. It returns nil if the Value is empty.
  func (v Value) Swap(new any) (old any)

  // CompareAndSwap executes the compare-and-swap operation for the [Value].
  func (v Value) CompareAndSwap(old, new any) (swapped bool)
