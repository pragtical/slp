-- | Import `Data.IORef` to use the exported functions from `base`.
module Data.IORef where

  -- | Atomically modifies the contents of an IORef.
  atomicModifyIORef :: IORef a -> (a -> (a, b)) -> IO b

  -- | A strict version of atomicModifyIORef. This forces both the value stored in the IORef and the value returned.
  atomicModifyIORef' :: IORef a -> (a -> (a, b)) -> IO b

  -- | Variant of writeIORef. The prefix "atomic" relates to a fact that it imposes a reordering barrier, similar to atomicModifyIORef. Such a write will not be reordered with other reads or writes even on CPUs with weak memory model.
  atomicWriteIORef :: IORef a -> a -> IO ()

  -- | Make a Weak pointer to an IORef, using the second argument as a finalizer to run when IORef is garbage-collected
  mkWeakIORef :: IORef a -> IO () -> IO (Weak (IORef a))

  -- | Mutate the contents of an IORef, combining readIORef and writeIORef. This is not an atomic update, consider using atomicModifyIORef when operating in a multithreaded environment.
  modifyIORef :: IORef a -> (a -> a) -> IO ()

  -- | Strict version of modifyIORef. This is not an atomic update, consider using atomicModifyIORef' when operating in a multithreaded environment.
  modifyIORef' :: IORef a -> (a -> a) -> IO ()

  -- | Build a new IORef
  newIORef :: a -> IO (IORef a)

  -- | Read the value of an IORef.
  readIORef :: IORef a -> IO a

  -- | Write a new value into an IORef.
  writeIORef :: IORef a -> a -> IO ()
