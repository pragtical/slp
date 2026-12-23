-- | Import `GHC.RTS.Flags` to use the exported functions from `base`.
module GHC.RTS.Flags where

  -- | Apply `GHC.RTS.Flags.getCCFlags` at type `IO CCFlags`.
  getCCFlags :: IO CCFlags

  -- | Apply `GHC.RTS.Flags.getConcFlags` at type `IO ConcFlags`.
  getConcFlags :: IO ConcFlags

  -- | Apply `GHC.RTS.Flags.getDebugFlags` at type `IO DebugFlags`.
  getDebugFlags :: IO DebugFlags

  -- | Apply `GHC.RTS.Flags.getGCFlags` at type `IO GCFlags`.
  getGCFlags :: IO GCFlags

  -- | &copy; The University of Glasgow and othersLicensed under a BSD-style license (see top of the page). https://downloads.haskell.org/~ghc/9.14.1/docs/libraries/base-4.22.0.0-66f8/GHC-RTS-Flags.html
  getHpcFlags :: IO HpcFlags

  -- | Apply `GHC.RTS.Flags.getMiscFlags` at type `IO MiscFlags`.
  getMiscFlags :: IO MiscFlags

  -- | Apply `GHC.RTS.Flags.getParFlags` at type `IO ParFlags`.
  getParFlags :: IO ParFlags

  -- | Apply `GHC.RTS.Flags.getProfFlags` at type `IO ProfFlags`.
  getProfFlags :: IO ProfFlags

  -- | Apply `GHC.RTS.Flags.getRTSFlags` at type `IO RTSFlags`.
  getRTSFlags :: IO RTSFlags

  -- | Apply `GHC.RTS.Flags.getTickyFlags` at type `IO TickyFlags`.
  getTickyFlags :: IO TickyFlags

  -- | Apply `GHC.RTS.Flags.getTraceFlags` at type `IO TraceFlags`.
  getTraceFlags :: IO TraceFlags

  -- | Apply `GHC.RTS.Flags.gcFlags` at type `RTSFlags -> GCFlags`.
  gcFlags :: RTSFlags -> GCFlags

  -- | Apply `GHC.RTS.Flags.concurrentFlags` at type `RTSFlags -> ConcFlags`.
  concurrentFlags :: RTSFlags -> ConcFlags

  -- | Apply `GHC.RTS.Flags.miscFlags` at type `RTSFlags -> MiscFlags`.
  miscFlags :: RTSFlags -> MiscFlags

  -- | Apply `GHC.RTS.Flags.debugFlags` at type `RTSFlags -> DebugFlags`.
  debugFlags :: RTSFlags -> DebugFlags

  -- | Apply `GHC.RTS.Flags.costCentreFlags` at type `RTSFlags -> CCFlags`.
  costCentreFlags :: RTSFlags -> CCFlags

  -- | Apply `GHC.RTS.Flags.profilingFlags` at type `RTSFlags -> ProfFlags`.
  profilingFlags :: RTSFlags -> ProfFlags

  -- | Apply `GHC.RTS.Flags.traceFlags` at type `RTSFlags -> TraceFlags`.
  traceFlags :: RTSFlags -> TraceFlags

  -- | Apply `GHC.RTS.Flags.tickyFlags` at type `RTSFlags -> TickyFlags`.
  tickyFlags :: RTSFlags -> TickyFlags

  -- | Apply `GHC.RTS.Flags.parFlags` at type `RTSFlags -> ParFlags`.
  parFlags :: RTSFlags -> ParFlags

  -- | Apply `GHC.RTS.Flags.hpcFlags` at type `RTSFlags -> HpcFlags`.
  hpcFlags :: RTSFlags -> HpcFlags

  -- | Apply `GHC.RTS.Flags.statsFile` at type `GCFlags -> Maybe FilePath`.
  statsFile :: GCFlags -> Maybe FilePath

  -- | Apply `GHC.RTS.Flags.giveStats` at type `GCFlags -> GiveGCStats`.
  giveStats :: GCFlags -> GiveGCStats

  -- | Apply `GHC.RTS.Flags.maxStkSize` at type `GCFlags -> Word32`.
  maxStkSize :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.initialStkSize` at type `GCFlags -> Word32`.
  initialStkSize :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.stkChunkSize` at type `GCFlags -> Word32`.
  stkChunkSize :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.stkChunkBufferSize` at type `GCFlags -> Word32`.
  stkChunkBufferSize :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.maxHeapSize` at type `GCFlags -> Word32`.
  maxHeapSize :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.minAllocAreaSize` at type `GCFlags -> Word32`.
  minAllocAreaSize :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.largeAllocLim` at type `GCFlags -> Word32`.
  largeAllocLim :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.nurseryChunkSize` at type `GCFlags -> Word32`.
  nurseryChunkSize :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.minOldGenSize` at type `GCFlags -> Word32`.
  minOldGenSize :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.heapSizeSuggestion` at type `GCFlags -> Word32`.
  heapSizeSuggestion :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.heapSizeSuggestionAuto` at type `GCFlags -> Bool`.
  heapSizeSuggestionAuto :: GCFlags -> Bool

  -- | Apply `GHC.RTS.Flags.oldGenFactor` at type `GCFlags -> Double`.
  oldGenFactor :: GCFlags -> Double

  -- | Apply `GHC.RTS.Flags.returnDecayFactor` at type `GCFlags -> Double`.
  returnDecayFactor :: GCFlags -> Double

  -- | Apply `GHC.RTS.Flags.pcFreeHeap` at type `GCFlags -> Double`.
  pcFreeHeap :: GCFlags -> Double

  -- | Apply `GHC.RTS.Flags.generations` at type `GCFlags -> Word32`.
  generations :: GCFlags -> Word32

  -- | Apply `GHC.RTS.Flags.squeezeUpdFrames` at type `GCFlags -> Bool`.
  squeezeUpdFrames :: GCFlags -> Bool

  -- | True = "compact all the time"
  compact :: GCFlags -> Bool

  -- | Apply `GHC.RTS.Flags.compactThreshold` at type `GCFlags -> Double`.
  compactThreshold :: GCFlags -> Double

  -- | use "mostly mark-sweep" instead of copying for the oldest generation
  sweep :: GCFlags -> Bool

  -- | Apply `GHC.RTS.Flags.ringBell` at type `GCFlags -> Bool`.
  ringBell :: GCFlags -> Bool

  -- | Apply `GHC.RTS.Flags.idleGCDelayTime` at type `GCFlags -> RtsTime`.
  idleGCDelayTime :: GCFlags -> RtsTime

  -- | Apply `GHC.RTS.Flags.doIdleGC` at type `GCFlags -> Bool`.
  doIdleGC :: GCFlags -> Bool

  -- | address to ask the OS for memory
  heapBase :: GCFlags -> Word

  -- | Apply `GHC.RTS.Flags.allocLimitGrace` at type `GCFlags -> Word`.
  allocLimitGrace :: GCFlags -> Word

  -- | Apply `GHC.RTS.Flags.numa` at type `GCFlags -> Bool`.
  numa :: GCFlags -> Bool

  -- | Apply `GHC.RTS.Flags.numaMask` at type `GCFlags -> Word`.
  numaMask :: GCFlags -> Word

  -- | Apply `GHC.RTS.Flags.ctxtSwitchTime` at type `ConcFlags -> RtsTime`.
  ctxtSwitchTime :: ConcFlags -> RtsTime

  -- | Apply `GHC.RTS.Flags.ctxtSwitchTicks` at type `ConcFlags -> Int`.
  ctxtSwitchTicks :: ConcFlags -> Int

  -- | Apply `GHC.RTS.Flags.tickInterval` at type `MiscFlags -> RtsTime`.
  tickInterval :: MiscFlags -> RtsTime

  -- | Apply `GHC.RTS.Flags.installSignalHandlers` at type `MiscFlags -> Bool`.
  installSignalHandlers :: MiscFlags -> Bool

  -- | Apply `GHC.RTS.Flags.installSEHHandlers` at type `MiscFlags -> Bool`.
  installSEHHandlers :: MiscFlags -> Bool

  -- | Apply `GHC.RTS.Flags.generateCrashDumpFile` at type `MiscFlags -> Bool`.
  generateCrashDumpFile :: MiscFlags -> Bool

  -- | Apply `GHC.RTS.Flags.generateStackTrace` at type `MiscFlags -> Bool`.
  generateStackTrace :: MiscFlags -> Bool

  -- | Apply `GHC.RTS.Flags.machineReadable` at type `MiscFlags -> Bool`.
  machineReadable :: MiscFlags -> Bool

  -- | Apply `GHC.RTS.Flags.disableDelayedOsMemoryReturn` at type `MiscFlags -> Bool`.
  disableDelayedOsMemoryReturn :: MiscFlags -> Bool

  -- | Apply `GHC.RTS.Flags.internalCounters` at type `MiscFlags -> Bool`.
  internalCounters :: MiscFlags -> Bool

  -- | Apply `GHC.RTS.Flags.linkerAlwaysPic` at type `MiscFlags -> Bool`.
  linkerAlwaysPic :: MiscFlags -> Bool

  -- | address to ask the OS for memory for the linker, 0 ==> off
  linkerMemBase :: MiscFlags -> Word

  -- | Apply `GHC.RTS.Flags.ioManager` at type `MiscFlags -> IoManagerFlag`.
  ioManager :: MiscFlags -> IoManagerFlag

  -- | Apply `GHC.RTS.Flags.numIoWorkerThreads` at type `MiscFlags -> Word32`.
  numIoWorkerThreads :: MiscFlags -> Word32

  -- | Apply `GHC.RTS.Flags.scheduler` at type `DebugFlags -> Bool`.
  scheduler :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.interpreter` at type `DebugFlags -> Bool`.
  interpreter :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.weak` at type `DebugFlags -> Bool`.
  weak :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.gccafs` at type `DebugFlags -> Bool`.
  gccafs :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.gc` at type `DebugFlags -> Bool`.
  gc :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.nonmoving_gc` at type `DebugFlags -> Bool`.
  nonmoving_gc :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.block_alloc` at type `DebugFlags -> Bool`.
  block_alloc :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.sanity` at type `DebugFlags -> Bool`.
  sanity :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.stable` at type `DebugFlags -> Bool`.
  stable :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.prof` at type `DebugFlags -> Bool`.
  prof :: DebugFlags -> Bool

  -- | l the object linker
  linker :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.apply` at type `DebugFlags -> Bool`.
  apply :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.stm` at type `DebugFlags -> Bool`.
  stm :: DebugFlags -> Bool

  -- | z stack squeezing & lazy blackholing
  squeeze :: DebugFlags -> Bool

  -- | c coverage
  hpc :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.sparks` at type `DebugFlags -> Bool`.
  sparks :: DebugFlags -> Bool

  -- | Apply `GHC.RTS.Flags.doCostCentres` at type `CCFlags -> DoCostCentres`.
  doCostCentres :: CCFlags -> DoCostCentres

  -- | Apply `GHC.RTS.Flags.profilerTicks` at type `CCFlags -> Int`.
  profilerTicks :: CCFlags -> Int

  -- | Apply `GHC.RTS.Flags.msecsPerTick` at type `CCFlags -> Int`.
  msecsPerTick :: CCFlags -> Int

  -- | Apply `GHC.RTS.Flags.doHeapProfile` at type `ProfFlags -> DoHeapProfile`.
  doHeapProfile :: ProfFlags -> DoHeapProfile

  -- | time between samples
  heapProfileInterval :: ProfFlags -> RtsTime

  -- | ticks between samples (derived)
  heapProfileIntervalTicks :: ProfFlags -> Word

  -- | Apply `GHC.RTS.Flags.startHeapProfileAtStartup` at type `ProfFlags -> Bool`.
  startHeapProfileAtStartup :: ProfFlags -> Bool

  -- | Since: base-4.20.0.0
  startTimeProfileAtStartup :: ProfFlags -> Bool

  -- | Apply `GHC.RTS.Flags.showCCSOnException` at type `ProfFlags -> Bool`.
  showCCSOnException :: ProfFlags -> Bool

  -- | Since: base-4.20.0.0
  automaticEraIncrement :: ProfFlags -> Bool

  -- | Apply `GHC.RTS.Flags.maxRetainerSetSize` at type `ProfFlags -> Word`.
  maxRetainerSetSize :: ProfFlags -> Word

  -- | Apply `GHC.RTS.Flags.ccsLength` at type `ProfFlags -> Word`.
  ccsLength :: ProfFlags -> Word

  -- | Apply `GHC.RTS.Flags.modSelector` at type `ProfFlags -> Maybe String`.
  modSelector :: ProfFlags -> Maybe String

  -- | Apply `GHC.RTS.Flags.descrSelector` at type `ProfFlags -> Maybe String`.
  descrSelector :: ProfFlags -> Maybe String

  -- | Apply `GHC.RTS.Flags.typeSelector` at type `ProfFlags -> Maybe String`.
  typeSelector :: ProfFlags -> Maybe String

  -- | Apply `GHC.RTS.Flags.ccSelector` at type `ProfFlags -> Maybe String`.
  ccSelector :: ProfFlags -> Maybe String

  -- | Apply `GHC.RTS.Flags.ccsSelector` at type `ProfFlags -> Maybe String`.
  ccsSelector :: ProfFlags -> Maybe String

  -- | Apply `GHC.RTS.Flags.retainerSelector` at type `ProfFlags -> Maybe String`.
  retainerSelector :: ProfFlags -> Maybe String

  -- | Apply `GHC.RTS.Flags.bioSelector` at type `ProfFlags -> Maybe String`.
  bioSelector :: ProfFlags -> Maybe String

  -- | Since: base-4.20.0.0
  eraSelector :: ProfFlags -> Word

  -- | Apply `GHC.RTS.Flags.tracing` at type `TraceFlags -> DoTrace`.
  tracing :: TraceFlags -> DoTrace

  -- | show timestamp in stderr output
  timestamp :: TraceFlags -> Bool

  -- | trace scheduler events
  traceScheduler :: TraceFlags -> Bool

  -- | trace GC events
  traceGc :: TraceFlags -> Bool

  -- | trace nonmoving GC heap census samples
  traceNonmovingGc :: TraceFlags -> Bool

  -- | trace spark events by a sampled method
  sparksSampled :: TraceFlags -> Bool

  -- | trace spark events 100% accurately
  sparksFull :: TraceFlags -> Bool

  -- | trace user events (emitted from Haskell code)
  user :: TraceFlags -> Bool

  -- | Apply `GHC.RTS.Flags.showTickyStats` at type `TickyFlags -> Bool`.
  showTickyStats :: TickyFlags -> Bool

  -- | Apply `GHC.RTS.Flags.tickyFile` at type `TickyFlags -> Maybe FilePath`.
  tickyFile :: TickyFlags -> Maybe FilePath

  -- | Apply `GHC.RTS.Flags.nCapabilities` at type `ParFlags -> Word32`.
  nCapabilities :: ParFlags -> Word32

  -- | Apply `GHC.RTS.Flags.migrate` at type `ParFlags -> Bool`.
  migrate :: ParFlags -> Bool

  -- | Apply `GHC.RTS.Flags.maxLocalSparks` at type `ParFlags -> Word32`.
  maxLocalSparks :: ParFlags -> Word32

  -- | Apply `GHC.RTS.Flags.parGcEnabled` at type `ParFlags -> Bool`.
  parGcEnabled :: ParFlags -> Bool

  -- | Apply `GHC.RTS.Flags.parGcGen` at type `ParFlags -> Word32`.
  parGcGen :: ParFlags -> Word32

  -- | Apply `GHC.RTS.Flags.parGcLoadBalancingEnabled` at type `ParFlags -> Bool`.
  parGcLoadBalancingEnabled :: ParFlags -> Bool

  -- | Apply `GHC.RTS.Flags.parGcLoadBalancingGen` at type `ParFlags -> Word32`.
  parGcLoadBalancingGen :: ParFlags -> Word32

  -- | Apply `GHC.RTS.Flags.parGcNoSyncWithIdle` at type `ParFlags -> Word32`.
  parGcNoSyncWithIdle :: ParFlags -> Word32

  -- | Apply `GHC.RTS.Flags.parGcThreads` at type `ParFlags -> Word32`.
  parGcThreads :: ParFlags -> Word32

  -- | Apply `GHC.RTS.Flags.setAffinity` at type `ParFlags -> Bool`.
  setAffinity :: ParFlags -> Bool

  -- | Controls whether a program.tix file is read at the start of execution to initialize the RTS internal HPC datastructures.
  readTixFile :: HpcFlags -> Bool

  -- | Controls whether the program.tix file should be written after the execution of the program.
  writeTixFile :: HpcFlags -> Bool
