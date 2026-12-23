-- | Import `GHC.IORef` to use the exported functions from `base`.
module GHC.IORef where

  -- | A strict version of atomicModifyIORef. This forces both the value stored in the IORef and the value returned.
  atomicModifyIORef' :: IORef a -> (a -> (a, b)) -> IO b

  -- | Atomically apply a function to the contents of an IORef and return the old and new values. The result of the function is forced.
  atomicModifyIORef'_ :: IORef a -> (a -> a) -> IO (a, a)

  -- | Atomically apply a function to the contents of an IORef, installing its first component in the IORef and returning the old contents and the result of applying the function. The result of the function application (the pair) is forced, but neither of its components is.
  atomicModifyIORef2 :: IORef a -> (a -> (a, b)) -> IO (a, (a, b))

  -- | Atomically apply a function to the contents of an IORef, installing its first component in the IORef and returning the old contents and the result of applying the function. The result of the function application (the pair) is not forced. As a result, this can lead to memory leaks. It is generally better to use atomicModifyIORef2.
  atomicModifyIORef2Lazy :: IORef a -> (a -> (a, b)) -> IO (a, (a, b))

  -- | Atomically apply a function to the contents of an IORef and return the old and new values. The result of the function is not forced. As this can lead to a memory leak, it is usually better to use atomicModifyIORef'_.
  atomicModifyIORefLazy_ :: IORef a -> (a -> a) -> IO (a, a)

  -- | A version of atomicModifyIORef that forces the (pair) result of the function.
  atomicModifyIORefP :: IORef a -> (a -> (a, b)) -> IO b

  -- | Atomically replace the contents of an IORef, returning the old contents.
  atomicSwapIORef :: IORef a -> a -> IO a

  -- | Build a new IORef
  newIORef :: a -> IO (IORef a)

  -- | Read the value of an IORef.
  readIORef :: IORef a -> IO a

  -- | Write a new value into an IORef.
  writeIORef :: IORef a -> a -> IO ()
