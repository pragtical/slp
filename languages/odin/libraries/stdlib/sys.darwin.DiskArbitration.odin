import "core:sys/darwin/DiskArbitration"

// Use `import "core:sys/darwin/DiskArbitration"` for disk arbitration support. The module provides `DiskAppearedCallback`, `DiskClaimCallback`, `DiskClaimReleaseCallback` and `DiskDescriptionChangedCallback`.
package darwin_DiskArbitration
  // Callback invoked by `DiskArbitration` for disk appeared. Keep the context pointer valid until the callback is unregistered.
  DiskAppearedCallback :: proc( disk: DiskRef, _context: rawptr )
  // Callback invoked by `DiskArbitration` for disk claim. Keep the context pointer valid until the callback is unregistered.
  DiskClaimCallback :: proc( disk: DiskRef, dissenter: DissenterRef, _context: rawptr )
  // Callback invoked by `DiskArbitration` for disk claim release. Keep the context pointer valid until the callback is unregistered.
  DiskClaimReleaseCallback :: proc( disk: DiskRef, _context: rawptr ) -> DissenterRef
  // Callback invoked by `DiskArbitration` for disk description changed. Keep the context pointer valid until the callback is unregistered.
  DiskDescriptionChangedCallback :: proc( disk: DiskRef, keys: CF.ArrayRef, _context: rawptr )
  // Callback invoked by `DiskArbitration` for disk disappeared. Keep the context pointer valid until the callback is unregistered.
  DiskDisappearedCallback :: proc( disk: DiskRef, _context: rawptr )
  // Callback invoked by `DiskArbitration` for disk eject approval. Keep the context pointer valid until the callback is unregistered.
  DiskEjectApprovalCallback :: proc( disk: DiskRef, _context: rawptr ) -> DissenterRef
  // Callback invoked by `DiskArbitration` for disk eject. Keep the context pointer valid until the callback is unregistered.
  DiskEjectCallback :: proc( disk: DiskRef, dissenter: DissenterRef, _context: rawptr )
  // Callback invoked by `DiskArbitration` for disk mount approval. Keep the context pointer valid until the callback is unregistered.
  DiskMountApprovalCallback :: proc( disk: DiskRef, _context: rawptr ) -> DissenterRef
  // Callback invoked by `DiskArbitration` for disk mount. Keep the context pointer valid until the callback is unregistered.
  DiskMountCallback :: proc( disk: DiskRef, dissenter: DissenterRef, _context: rawptr )
  // Callback invoked by `DiskArbitration` for disk peek. Keep the context pointer valid until the callback is unregistered.
  DiskPeekCallback :: proc( disk: DiskRef, _context: rawptr )
  // Callback invoked by `DiskArbitration` for disk rename. Keep the context pointer valid until the callback is unregistered.
  DiskRenameCallback :: proc( disk: DiskRef, dissenter: DissenterRef, _context: rawptr )
  // Callback invoked by `DiskArbitration` for disk unmount approval. Keep the context pointer valid until the callback is unregistered.
  DiskUnmountApprovalCallback :: proc( disk: DiskRef, _context: rawptr ) -> DissenterRef
  // Callback invoked by `DiskArbitration` for disk unmount. Keep the context pointer valid until the callback is unregistered.
  DiskUnmountCallback :: proc( disk: DiskRef, dissenter: DissenterRef, _context: rawptr )
