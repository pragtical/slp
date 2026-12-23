// Package iter provides basic definitions and operations related to iterators over sequences.
package iter // import "iter"

// Seq is an iterator over sequences of individual values. When called as seq(yield), seq calls yield(v) for each value v in the sequence, stopping early if yield returns false. See the [iter] package documentation for more details.
type Seq struct{}

// Seq2 is an iterator over sequences of pairs of values, most commonly key-value pairs. When called as seq(yield), seq calls yield(k, v) for each pair (k, v) in the sequence, stopping early if yield returns false. See the [iter] package documentation for more details.
type Seq2 struct{}

// Pull converts the “push-style” iterator sequence seq into a “pull-style” iterator accessed by the two functions next and stop.
func Pull(seq Seq[V]) (next func() (V, bool), stop func())

// Pull2 converts the “push-style” iterator sequence seq into a “pull-style” iterator accessed by the two functions next and stop.
func Pull2(seq Seq2[K, V]) (next func() (K, V, bool), stop func())
