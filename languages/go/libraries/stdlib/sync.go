// Package sync provides basic synchronization primitives such as mutual exclusion locks.
package sync // import "sync"

// Cond implements a condition variable, a rendezvous point for goroutines waiting for or announcing the occurrence of an event.
type Cond struct{}

  // L is held while observing or changing the condition
  L Locker

  // Wait atomically unlocks c.L and suspends execution of the calling goroutine. After later resuming execution, Wait locks c.L before returning. Unlike in other systems, Wait cannot return unless awoken by [Cond.Broadcast] or [Cond.Signal].
  func (v Cond) Wait()

  // Signal wakes one goroutine waiting on c, if there is any.
  func (v Cond) Signal()

  // Broadcast wakes all goroutines waiting on c.
  func (v Cond) Broadcast()

// NewCond returns a new Cond with Locker l.
func NewCond(l Locker) *Cond

// Map is like a Go map[any]any but is safe for concurrent use by multiple goroutines without additional locking or coordination. Loads, stores, and deletes run in amortized constant time.
type Map struct{}

  // Load returns the value stored in the map for a key, or nil if no value is present. The ok result indicates whether value was found in the map.
  func (v Map) Load(key any) (value any, ok bool)

  // Store sets the value for a key.
  func (v Map) Store(key, value any)

  // Clear deletes all the entries, resulting in an empty Map.
  func (v Map) Clear()

  // LoadOrStore returns the existing value for the key if present. Otherwise, it stores and returns the given value. The loaded result is true if the value was loaded, false if stored.
  func (v Map) LoadOrStore(key, value any) (actual any, loaded bool)

  // LoadAndDelete deletes the value for a key, returning the previous value if any. The loaded result reports whether the key was present.
  func (v Map) LoadAndDelete(key any) (value any, loaded bool)

  // Delete deletes the value for a key. If the key is not in the map, Delete does nothing.
  func (v Map) Delete(key any)

  // Swap swaps the value for a key and returns the previous value if any. The loaded result reports whether the key was present.
  func (v Map) Swap(key, value any) (previous any, loaded bool)

  // CompareAndSwap swaps the old and new values for key if the value stored in the map is equal to old. The old value must be of a comparable type.
  func (v Map) CompareAndSwap(key, old, new any) (swapped bool)

  // CompareAndDelete deletes the entry for key if its value is equal to old. The old value must be of a comparable type.
  func (v Map) CompareAndDelete(key, old any) (deleted bool)

  // Range calls f sequentially for each key and value present in the map. If f returns false, range stops the iteration.
  func (v Map) Range(f func(key, value any) bool)

// A Mutex is a mutual exclusion lock. The zero value for a Mutex is an unlocked mutex.
type Mutex struct{}

  // Lock locks m. If the lock is already in use, the calling goroutine blocks until the mutex is available.
  func (v Mutex) Lock()

  // TryLock tries to lock m and reports whether it succeeded.
  func (v Mutex) TryLock() bool

  // Unlock unlocks m. It is a run-time error if m is not locked on entry to Unlock.
  func (v Mutex) Unlock()

// A Locker represents an object that can be locked and unlocked.
type Locker struct{}

  // Lock for `Locker`. See [the package reference](https://pkg.go.dev/sync#Locker.Lock).
  func (v Locker) Lock()

  // Unlock for `Locker`. See [the package reference](https://pkg.go.dev/sync#Locker.Unlock).
  func (v Locker) Unlock()

// Once is an object that will perform exactly one action.
type Once struct{}

  // Do calls the function f if and only if Do is being called for the first time for this instance of [Once]. In other words, given
  func (v Once) Do(f func())

// OnceFunc returns a function that invokes f only once. The returned function may be called concurrently.
func OnceFunc(f func()) func()

// OnceValue returns a function that invokes f only once and returns the value returned by f. The returned function may be called concurrently.
func OnceValue(f func() T) func() T

// OnceValues returns a function that invokes f only once and returns the values returned by f. The returned function may be called concurrently.
func OnceValues(f func() (T1, T2)) func() (T1, T2)

// A Pool is a set of temporary objects that may be individually saved and retrieved.
type Pool struct{}

  // New optionally specifies a function to generate a value when Get would otherwise return nil. It may not be changed concurrently with calls to Get.
  New func() any

  // Put adds x to the pool.
  func (v Pool) Put(x any)

  // Get selects an arbitrary item from the [Pool], removes it from the Pool, and returns it to the caller. Get may choose to ignore the pool and treat it as empty. Callers should not assume any relation between values passed to [Pool.Put] and the values returned by Get.
  func (v Pool) Get() any

// A RWMutex is a reader/writer mutual exclusion lock. The lock can be held by an arbitrary number of readers or a single writer. The zero value for a RWMutex is an unlocked mutex.
type RWMutex struct{}

  // RLock locks rw for reading.
  func (v RWMutex) RLock()

  // TryRLock tries to lock rw for reading and reports whether it succeeded.
  func (v RWMutex) TryRLock() bool

  // RUnlock undoes a single [RWMutex.RLock] call; it does not affect other simultaneous readers. It is a run-time error if rw is not locked for reading on entry to RUnlock.
  func (v RWMutex) RUnlock()

  // Lock locks rw for writing. If the lock is already locked for reading or writing, Lock blocks until the lock is available.
  func (v RWMutex) Lock()

  // TryLock tries to lock rw for writing and reports whether it succeeded.
  func (v RWMutex) TryLock() bool

  // Unlock unlocks rw for writing. It is a run-time error if rw is not locked for writing on entry to Unlock.
  func (v RWMutex) Unlock()

  // RLocker returns a [Locker] interface that implements the [Locker.Lock] and [Locker.Unlock] methods by calling rw.RLock and rw.RUnlock.
  func (v RWMutex) RLocker() Locker

// A WaitGroup is a counting semaphore typically used to wait for a group of goroutines or tasks to finish.
type WaitGroup struct{}

  // Add adds delta, which may be negative, to the [WaitGroup] task counter. If the counter becomes zero, all goroutines blocked on [WaitGroup.Wait] are released. If the counter goes negative, Add panics.
  func (v WaitGroup) Add(delta int)

  // Done decrements the [WaitGroup] task counter by one. It is equivalent to Add(-1).
  func (v WaitGroup) Done()

  // Wait blocks until the [WaitGroup] task counter is zero.
  func (v WaitGroup) Wait()

  // Go calls f in a new goroutine and adds that task to the [WaitGroup]. When f returns, the task is removed from the WaitGroup.
  func (v WaitGroup) Go(f func())
