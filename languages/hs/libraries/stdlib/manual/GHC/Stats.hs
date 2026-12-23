-- | Import `GHC.Stats` to use the exported functions from `base`.
module GHC.Stats where

  -- | Apply `GHC.Stats.getRTSStats` at type `IO RTSStats`.
  getRTSStats :: IO RTSStats

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-Stats.html
  getRTSStatsEnabled :: IO Bool

  -- | Total number of GCs
  gcs :: RTSStats -> Word32

  -- | Total number of major (oldest generation) GCs
  major_gcs :: RTSStats -> Word32

  -- | Total bytes allocated
  allocated_bytes :: RTSStats -> Word64

  -- | Maximum live data (including large objects + compact regions) in the heap. Updated after a major GC.
  max_live_bytes :: RTSStats -> Word64

  -- | Maximum live data in large objects
  max_large_objects_bytes :: RTSStats -> Word64

  -- | Maximum live data in compact regions
  max_compact_bytes :: RTSStats -> Word64

  -- | Maximum slop
  max_slop_bytes :: RTSStats -> Word64

  -- | Maximum memory in use by the RTS
  max_mem_in_use_bytes :: RTSStats -> Word64

  -- | Sum of live bytes across all major GCs. Divided by major_gcs gives the average live data over the lifetime of the program.
  cumulative_live_bytes :: RTSStats -> Word64

  -- | Sum of copied_bytes across all GCs
  copied_bytes :: RTSStats -> Word64

  -- | Sum of copied_bytes across all parallel GCs
  par_copied_bytes :: RTSStats -> Word64

  -- | Sum of par_max_copied_bytes across all parallel GCs. Deprecated.
  cumulative_par_max_copied_bytes :: RTSStats -> Word64

  -- | Sum of par_balanced_copied bytes across all parallel GCs
  cumulative_par_balanced_copied_bytes :: RTSStats -> Word64

  -- | Total CPU time used by the init phase @since base-4.12.0.0
  init_cpu_ns :: RTSStats -> RtsTime

  -- | Total elapsed time used by the init phase @since base-4.12.0.0
  init_elapsed_ns :: RTSStats -> RtsTime

  -- | Total CPU time used by the mutator
  mutator_cpu_ns :: RTSStats -> RtsTime

  -- | Total elapsed time used by the mutator
  mutator_elapsed_ns :: RTSStats -> RtsTime

  -- | Total CPU time used by the GC
  gc_cpu_ns :: RTSStats -> RtsTime

  -- | Total elapsed time used by the GC
  gc_elapsed_ns :: RTSStats -> RtsTime

  -- | Total CPU time (at the previous GC)
  cpu_ns :: RTSStats -> RtsTime

  -- | Total elapsed time (at the previous GC)
  elapsed_ns :: RTSStats -> RtsTime

  -- | The total CPU time used during the post-mark pause phase of the concurrent nonmoving GC.
  nonmoving_gc_sync_cpu_ns :: RTSStats -> RtsTime

  -- | The total time elapsed during the post-mark pause phase of the concurrent nonmoving GC.
  nonmoving_gc_sync_elapsed_ns :: RTSStats -> RtsTime

  -- | The maximum elapsed length of any post-mark pause phase of the concurrent nonmoving GC.
  nonmoving_gc_sync_max_elapsed_ns :: RTSStats -> RtsTime

  -- | The total CPU time used by the nonmoving GC.
  nonmoving_gc_cpu_ns :: RTSStats -> RtsTime

  -- | The total time elapsed during which there is a nonmoving GC active.
  nonmoving_gc_elapsed_ns :: RTSStats -> RtsTime

  -- | The maximum time elapsed during any nonmoving GC cycle.
  nonmoving_gc_max_elapsed_ns :: RTSStats -> RtsTime

  -- | Details about the most recent GC
  gc :: RTSStats -> GCDetails

  -- | The generation number of this GC
  gcdetails_gen :: GCDetails -> Word32

  -- | Number of threads used in this GC
  gcdetails_threads :: GCDetails -> Word32

  -- | Number of bytes allocated since the previous GC
  gcdetails_allocated_bytes :: GCDetails -> Word64

  -- | Total amount of live data in the heap (includes large + compact data). Updated after every GC. Data in uncollected generations (in minor GCs) are considered live.
  gcdetails_live_bytes :: GCDetails -> Word64

  -- | Total amount of live data in large objects
  gcdetails_large_objects_bytes :: GCDetails -> Word64

  -- | Total amount of live data in compact regions
  gcdetails_compact_bytes :: GCDetails -> Word64

  -- | Total amount of slop (wasted memory)
  gcdetails_slop_bytes :: GCDetails -> Word64

  -- | Total amount of memory in use by the RTS
  gcdetails_mem_in_use_bytes :: GCDetails -> Word64

  -- | Total amount of data copied during this GC
  gcdetails_copied_bytes :: GCDetails -> Word64

  -- | In parallel GC, the max amount of data copied by any one thread. Deprecated.
  gcdetails_par_max_copied_bytes :: GCDetails -> Word64

  -- | In parallel GC, the amount of balanced data copied by all threads
  gcdetails_par_balanced_copied_bytes :: GCDetails -> Word64

  -- | The amount of memory lost due to block fragmentation in bytes. Block fragmentation is the difference between the amount of blocks retained by the RTS and the blocks that are in use. This occurs when megablocks are only sparsely used, eg, when data that cannot be moved retains a megablock.
  gcdetails_block_fragmentation_bytes :: GCDetails -> Word64

  -- | The time elapsed during synchronisation before GC
  gcdetails_sync_elapsed_ns :: GCDetails -> RtsTime

  -- | The CPU time used during GC itself
  gcdetails_cpu_ns :: GCDetails -> RtsTime

  -- | The time elapsed during GC itself
  gcdetails_elapsed_ns :: GCDetails -> RtsTime

  -- | The CPU time used during the post-mark pause phase of the concurrent nonmoving GC.
  gcdetails_nonmoving_gc_sync_cpu_ns :: GCDetails -> RtsTime

  -- | The time elapsed during the post-mark pause phase of the concurrent nonmoving GC.
  gcdetails_nonmoving_gc_sync_elapsed_ns :: GCDetails -> RtsTime
