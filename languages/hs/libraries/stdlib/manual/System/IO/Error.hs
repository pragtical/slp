-- | Import `System.IO.Error` to use the exported functions from `base`.
module System.IO.Error where

  -- | I/O error where the operation failed because one of its arguments already exists.
  alreadyExistsErrorType :: IOErrorType

  -- | I/O error where the operation failed because one of its arguments is a single-use resource, which is already being used.
  alreadyInUseErrorType :: IOErrorType

  -- | Adds a location description and maybe a file path and file handle to an IOError. If any of the file handle or file path is not given the corresponding value in the IOError remains unaltered.
  annotateIOError :: IOError -> String -> Maybe Handle -> Maybe FilePath -> IOError

  -- | The catchIOError function establishes a handler that receives any IOError raised in the action protected by catchIOError. An IOError is caught by the most recent handler established by one of the exception handling functions. These handlers are not selective: all IOErrors are caught. Exception propagation must be explicitly provided in a handler by re-raising any unwanted exceptions. For example, in
  catchIOError :: IO a -> (IOError -> IO a) -> IO a

  -- | I/O error where the operation failed because one of its arguments does not exist.
  doesNotExistErrorType :: IOErrorType

  -- | I/O error where the operation failed because the end of file has been reached.
  eofErrorType :: IOErrorType

  -- | I/O error where the operation failed because the device is full.
  fullErrorType :: IOErrorType

  -- | I/O error where the operation is not possible.
  illegalOperationErrorType :: IOErrorType

  -- | Apply `System.IO.Error.ioeGetErrorString` at type `IOError -> String`.
  ioeGetErrorString :: IOError -> String

  -- | Apply `System.IO.Error.ioeGetErrorType` at type `IOError -> IOErrorType`.
  ioeGetErrorType :: IOError -> IOErrorType

  -- | Apply `System.IO.Error.ioeGetFileName` at type `IOError -> Maybe FilePath`.
  ioeGetFileName :: IOError -> Maybe FilePath

  -- | Apply `System.IO.Error.ioeGetHandle` at type `IOError -> Maybe Handle`.
  ioeGetHandle :: IOError -> Maybe Handle

  -- | Apply `System.IO.Error.ioeGetLocation` at type `IOError -> String`.
  ioeGetLocation :: IOError -> String

  -- | Raise an IOError in the IO monad.
  ioError :: HasCallStack => IOError -> IO a

  -- | Apply `System.IO.Error.ioeSetErrorString` at type `IOError -> String -> IOError`.
  ioeSetErrorString :: IOError -> String -> IOError

  -- | Apply `System.IO.Error.ioeSetErrorType` at type `IOError -> IOErrorType -> IOError`.
  ioeSetErrorType :: IOError -> IOErrorType -> IOError

  -- | Apply `System.IO.Error.ioeSetFileName` at type `IOError -> FilePath -> IOError`.
  ioeSetFileName :: IOError -> FilePath -> IOError

  -- | Apply `System.IO.Error.ioeSetHandle` at type `IOError -> Handle -> IOError`.
  ioeSetHandle :: IOError -> Handle -> IOError

  -- | Apply `System.IO.Error.ioeSetLocation` at type `IOError -> String -> IOError`.
  ioeSetLocation :: IOError -> String -> IOError

  -- | An error indicating that an IO operation failed because one of its arguments already exists.
  isAlreadyExistsError :: IOError -> Bool

  -- | I/O error where the operation failed because one of its arguments already exists.
  isAlreadyExistsErrorType :: IOErrorType -> Bool

  -- | An error indicating that an IO operation failed because one of its arguments is a single-use resource, which is already being used (for example, opening the same file twice for writing might give this error).
  isAlreadyInUseError :: IOError -> Bool

  -- | I/O error where the operation failed because one of its arguments is a single-use resource, which is already being used.
  isAlreadyInUseErrorType :: IOErrorType -> Bool

  -- | An error indicating that an IO operation failed because one of its arguments does not exist.
  isDoesNotExistError :: IOError -> Bool

  -- | I/O error where the operation failed because one of its arguments does not exist.
  isDoesNotExistErrorType :: IOErrorType -> Bool

  -- | An error indicating that an IO operation failed because the end of file has been reached.
  isEOFError :: IOError -> Bool

  -- | I/O error where the operation failed because the end of file has been reached.
  isEOFErrorType :: IOErrorType -> Bool

  -- | An error indicating that an IO operation failed because the device is full.
  isFullError :: IOError -> Bool

  -- | I/O error where the operation failed because the device is full.
  isFullErrorType :: IOErrorType -> Bool

  -- | An error indicating that an IO operation failed because the operation was not possible. Any computation which returns an IO result may fail with isIllegalOperation. In some cases, an implementation will not be able to distinguish between the possible error causes. In this case it should fail with isIllegalOperation.
  isIllegalOperation :: IOError -> Bool

  -- | I/O error where the operation is not possible.
  isIllegalOperationErrorType :: IOErrorType -> Bool

  -- | An error indicating that an IO operation failed because the user does not have sufficient operating system privilege to perform that operation.
  isPermissionError :: IOError -> Bool

  -- | I/O error where the operation failed because the user does not have sufficient operating system privilege to perform that operation.
  isPermissionErrorType :: IOErrorType -> Bool

  -- | An error indicating that the operation failed because the resource vanished. See resourceVanishedErrorType.
  isResourceVanishedError :: IOError -> Bool

  -- | I/O error where the operation failed because the resource vanished. See resourceVanishedErrorType.
  isResourceVanishedErrorType :: IOErrorType -> Bool

  -- | A programmer-defined error value constructed using userError.
  isUserError :: IOError -> Bool

  -- | I/O error that is programmer-defined.
  isUserErrorType :: IOErrorType -> Bool

  -- | Construct an IOError of the given type where the second argument describes the error location and the third and fourth argument contain the file handle and file path of the file involved in the error if applicable.
  mkIOError :: IOErrorType -> String -> Maybe Handle -> Maybe FilePath -> IOError

  -- | Catch any IOError that occurs in the computation and throw a modified version.
  modifyIOError :: (IOError -> IOError) -> IO a -> IO a

  -- | I/O error where the operation failed because the user does not have sufficient operating system privilege to perform that operation.
  permissionErrorType :: IOErrorType

  -- | I/O error where the operation failed because the resource vanished. This happens when, for example, attempting to write to a closed socket or attempting to write to a named pipe that was deleted.
  resourceVanishedErrorType :: IOErrorType

  -- | The construct tryIOError comp exposes IO errors which occur within a computation, and which are not fully handled.
  tryIOError :: IO a -> IO (Either IOError a)

  -- | Construct an IOError value with a string describing the error. The fail method of the IO instance of the Monad class raises a userError, thus:
  userError :: String -> IOError

  -- | I/O error that is programmer-defined.
  userErrorType :: IOErrorType
