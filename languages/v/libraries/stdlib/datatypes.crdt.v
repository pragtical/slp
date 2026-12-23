// `datatypes.crdt` provides Conflict-free Replicated Data Types (CRDTs) for distributed and concurrent applications.
module crdt

  // LWWBias specifies the conflict resolution tie-breaker when add and remove timestamps are equal.
  pub enum LWWBias

  // id returns the replica identity of this counter.
  pub fn (s GCounter) id() string

  // increment increments the counter of this replica by 1.
  pub fn (s GCounter) increment()

  // increment_value increments the counter of this replica by the given value.
  // The value must be non-negative.
  pub fn (s GCounter) increment_value(val int)

  // merge combines the state of another GCounter into this counter.
  // For every replica, the maximum count between both counters is retained.
  // This operation is commutative, associative, and idempotent.
  pub fn (s GCounter) merge(other &GCounter)

  // value returns the total accumulated value across all known replicas.
  pub fn (s GCounter) value() int

  // add adds an element to the GSet.
  pub fn (s GSet) add(elem T)

  // elements returns an array of all elements present in the set.
  pub fn (s GSet) elements() []T

  // len returns the number of elements in the set.
  pub fn (s GSet) len() int

  // lookup returns true if the element exists in the set, false otherwise.
  pub fn (s GSet) lookup(elem T) bool

  // merge combines elements from another GSet into this set via set union.
  pub fn (s GSet) merge(other &GSet[T])

  // add adds an element to the set with the current UTC timestamp.
  pub fn (s LWWESet) add(elem T)

  // add_with_time adds an element to the set with a specified timestamp in nanoseconds.
  pub fn (s LWWESet) add_with_time(elem T, ts i64)

  // elements returns an array of all active elements currently belonging to the set.
  pub fn (s LWWESet) elements() []T

  // len returns the count of active elements currently belonging to the set.
  pub fn (s LWWESet) len() int

  // lookup checks whether an element is currently a member of the set.
  pub fn (s LWWESet) lookup(elem T) bool

  // merge combines state from another LWWESet, taking the maximum timestamp for each element.
  pub fn (s LWWESet) merge(other &LWWESet[T])

  // remove marks an element as removed with the current UTC timestamp.
  pub fn (s LWWESet) remove(elem T)

  // remove_with_time marks an element as removed with a specified timestamp in nanoseconds.
  pub fn (s LWWESet) remove_with_time(elem T, ts i64)

  // add inserts an element into the ORSet with a newly generated unique tag and returns that tag.
  pub fn (s ORSet) add(elem T) string

  // add_with_tag inserts an element into the ORSet with a specific unique tag.
  pub fn (s ORSet) add_with_tag(elem T, tag string)

  // elements returns an array of all active elements currently belonging to the set.
  pub fn (s ORSet) elements() []T

  // len returns the count of active elements currently belonging to the set.
  pub fn (s ORSet) len() int

  // lookup returns true if the element has at least one active tag that has not been removed.
  pub fn (s ORSet) lookup(elem T) bool

  // merge combines state from another ORSet by taking the union of add-tags and remove-tags.
  pub fn (s ORSet) merge(other &ORSet[T])

  // remove marks all currently observed tags of the given element as removed.
  pub fn (s ORSet) remove(elem T)

  // decrement decrements the counter value by 1.
  pub fn (s PNCounter) decrement()

  // decrement_value decrements the counter value by the provided positive delta.
  // The value must be non-negative.
  pub fn (s PNCounter) decrement_value(decr int)

  // id returns the replica identity of this PN-Counter.
  pub fn (s PNCounter) id() string

  // increment increments the counter value by 1.
  pub fn (s PNCounter) increment()

  // increment_value increments the counter value by the provided positive delta.
  // The value must be non-negative.
  pub fn (s PNCounter) increment_value(incr int)

  // merge combines both the positive and negative G-Counters of two PNCounters.
  pub fn (s PNCounter) merge(other &PNCounter)

  // value returns the current effective value of the PN-Counter (positive minus negative).
  pub fn (s PNCounter) value() int

  // add inserts an element into the add-set.
  pub fn (s TwoPhaseSet) add(elem T)

  // elements returns an array of all active elements currently belonging to the set.
  pub fn (s TwoPhaseSet) elements() []T

  // len returns the count of active elements currently belonging to the set.
  pub fn (s TwoPhaseSet) len() int

  // lookup returns true if the element is in the add-set and not in the remove-set.
  pub fn (s TwoPhaseSet) lookup(elem T) bool

  // merge combines both the add-set and remove-set with another TwoPhaseSet.
  pub fn (s TwoPhaseSet) merge(other &TwoPhaseSet[T])

  // remove marks an element as removed by adding it to the remove-set.
  pub fn (s TwoPhaseSet) remove(elem T)

  // new_gcounter creates a new GCounter with a randomly generated unique identity.
  pub fn new_gcounter() GCounter

  // new_gcounter_with_id creates a new GCounter with a specified replica identity.
  pub fn new_gcounter_with_id(id string) GCounter

  // new_gset creates a new empty GSet.
  pub fn new_gset() GSet[T]

  // new_lwweset creates a new empty LWWESet with the default add-wins bias.
  pub fn new_lwweset() LWWESet[T]

  // new_lwweset_with_bias creates a new empty LWWESet with the specified bias.
  pub fn new_lwweset_with_bias(bias LWWBias) LWWESet[T]

  // new_orset creates a new empty ORSet.
  pub fn new_orset() ORSet[T]

  // new_pncounter creates a new PNCounter with randomly generated identities.
  pub fn new_pncounter() PNCounter

  // new_pncounter_with_id creates a new PNCounter with the specified replica identity.
  pub fn new_pncounter_with_id(id string) PNCounter

  // new_two_phase_set creates a new empty TwoPhaseSet.
  pub fn new_two_phase_set() TwoPhaseSet[T]

  // GCounter represents a state-based grow-only counter (G-Counter) in CRDT.
  // It only supports monotonic increments and converges across replicas by taking
  // the maximum value observed for each replica identity.
  pub struct GCounter {
  }

  // GSet represents a Grow-only Set (G-Set) in CRDT.
  // Elements can only be added to the set; removals are not supported.
  // Merging two G-Sets performs a mathematical set union.
  pub struct GSet {
  }

  // LWWESet represents a Last-Write-Wins Element Set (LWW-Element-Set) in CRDT.
  // Each addition and removal associates a timestamp (nanoseconds) with the element.
  // In contrasts to 2P-Set, elements can be repeatedly added and removed.
  pub struct LWWESet {
  pub:
    // Bias of `LWWESet`. Defaults to `.add_wins`. Used by `lookup()`.
    bias LWWBias
  }

  // ORSet represents an Observed-Removed Set (OR-Set / Add-Wins Set) in CRDT.
  // Each addition generates a globally unique tag (ULID). A deletion of an element
  // moves all tags currently observed for that element into a removal set.
  // An element is present if there is at least one tag in the add-set that has not been removed.
  // Concurrent add and remove operations result in the add winning (Add-Wins).
  pub struct ORSet {
  }

  // PNCounter represents a state-based Positive-Negative Counter (PN-Counter) in CRDT.
  // It consists of two G-Counters: one tracking increments and the other tracking decrements.
  // It can both increase and decrease and converges across replicas.
  pub struct PNCounter {
  }

  // TwoPhaseSet represents a Two-Phase Set (2P-Set) in CRDT.
  // It consists of two Grow-only Sets (GSets): one for additions and one for removals.
  // An element can be added, and subsequently removed. Once removed, an element cannot be re-added.
  pub struct TwoPhaseSet {
  }
