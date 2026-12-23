import "core:sys/darwin/FSEvents"

// Use `import "core:sys/darwin/FSEvents"` for fs events support. The module provides `AliasFilterProcPtr`, `EventStreamCallback`, `FileOperationStatusProcPtr` and `IOCompletionProcPtr`.
package darwin_FSEvents
  // Alias filter proc pointer for `sys.darwin.FSEvents`. Usage: `darwin_FSEvents.AliasFilterProcPtr(quitFlag, myDataPtr)`.
  AliasFilterProcPtr :: proc( ref: ^Ref, quitFlag: ^CF.Boolean, myDataPtr: CF.Ptr ) -> CF.Boolean
  // Callback invoked by `FSEvents` for event stream. Keep the context pointer valid until the callback is unregistered.
  EventStreamCallback :: proc( streamRef: ConstFSEventStreamRef, clientCallBackInfo: rawptr, numEvents: cffi.size_t, eventPaths: rawptr, eventFlags: ^EventStreamEventFlags, eventIds: ^EventStreamEventId )
  // File operation status proc pointer for `sys.darwin.FSEvents`. Usage: `darwin_FSEvents.FileOperationStatusProcPtr(currentItem, stage, error, statusDictionary, info)`.
  FileOperationStatusProcPtr :: proc( fileOp: FileOperationRef, currentItem: ^Ref, stage: FileOperationStage, error: CF.OSStatus, statusDictionary: CF.DictionaryRef, info: rawptr )
  // IO completion proc pointer for `sys.darwin.FSEvents`. Import `core:sys/darwin/FSEvents` to use this operation.
  IOCompletionProcPtr :: proc( paramBlock: ParmBlkPtr )
  // Path file operation status proc pointer for `sys.darwin.FSEvents`. Usage: `darwin_FSEvents.PathFileOperationStatusProcPtr(currentItem, stage, error, statusDictionary, info)`.
  PathFileOperationStatusProcPtr :: proc( fileOp: FileOperationRef, currentItem: cstring, stage: FileOperationStage, error: CF.OSStatus, statusDictionary: CF.DictionaryRef, info: rawptr )
  // Volume eject proc pointer for `sys.darwin.FSEvents`. Usage: `darwin_FSEvents.VolumeEjectProcPtr(clientData, err, volumeRefNum, dissenter)`.
  VolumeEjectProcPtr :: proc( volumeOp: VolumeOperation, clientData: rawptr, err: CF.OSStatus, volumeRefNum: VolumeRefNum, dissenter: posix.pid_t )
  // Volume mount proc pointer for `sys.darwin.FSEvents`. Usage: `darwin_FSEvents.VolumeMountProcPtr(clientData, err, mountedVolumeRefNum)`.
  VolumeMountProcPtr :: proc( volumeOp: VolumeOperation, clientData: rawptr, err: CF.OSStatus, mountedVolumeRefNum: VolumeRefNum )
  // Volume unmount proc pointer for `sys.darwin.FSEvents`. Usage: `darwin_FSEvents.VolumeUnmountProcPtr(clientData, err, volumeRefNum, dissenter)`.
  VolumeUnmountProcPtr :: proc( volumeOp: VolumeOperation, clientData: rawptr, err: CF.OSStatus, volumeRefNum: VolumeRefNum, dissenter: posix.pid_t )
