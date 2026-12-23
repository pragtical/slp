use std::simd::with_exposed_provenance;
/// Converts addresses back to pointers, picking up some previously “exposed” provenance.
pub fn with_exposed_provenance( addr: Simd<usize, N>, ) -> Simd<*const T, N> { unimplemented!() }

use std::simd::with_exposed_provenance_mut;
/// Converts addresses back to mutable pointers, picking up some previously “exposed” provenance.
pub fn with_exposed_provenance_mut( addr: Simd<usize, N>, ) -> Simd<*mut T, N> { unimplemented!() }

use std::simd::without_provenance;
/// Creates pointers with the given addresses and no provenance.
pub fn without_provenance( addr: Simd<usize, N>, ) -> Simd<*const T, N> { unimplemented!() }

use std::simd::without_provenance_mut;
/// Creates mutable pointers with the given addresses and no provenance.
pub fn without_provenance_mut( addr: Simd<usize, N>, ) -> Simd<*mut T, N> { unimplemented!() }
