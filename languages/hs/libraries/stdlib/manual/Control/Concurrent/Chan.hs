-- | Import `Control.Concurrent.Chan` to use the exported functions from `base`.
module Control.Concurrent.Chan where

  -- | Duplicate a Chan: the duplicate channel begins empty, but data written to either channel from then on will be available from both. Hence this creates a kind of broadcast channel, where data written by anyone is seen by everyone else.
  dupChan :: Chan a -> IO (Chan a)

  -- | Return a lazy list representing the contents of the supplied Chan, much like hGetContents.
  getChanContents :: Chan a -> IO [a]

  -- | Build and return a new instance of Chan.
  newChan :: IO (Chan a)

  -- | Read the next value from the Chan. Blocks when the channel is empty. Since the read end of a channel is an MVar, this operation inherits fairness guarantees of MVars (e.g. threads blocked in this operation are woken up in FIFO order).
  readChan :: Chan a -> IO a

  -- | Write a value to a Chan.
  writeChan :: Chan a -> a -> IO ()

  -- | Write an entire list of items to a Chan.
  writeList2Chan :: Chan a -> [a] -> IO ()
