use linux::keyctl;

// Import `linux::keyctl` to use these exported functions.
export namespace keyctl {

  // Adds a key to the kernel's key management facility.
  // Build selector `+linux`.
  export fn add_key(keytype: str, name: str, payload: []u8, keyring: serial) (serial | error | nomem);

  // Maps a special key or keyring ID to the serial number of the key actually
  // representing that feature. If it does not exist and 'create' is true, then
  // the key or keyring will be created if it is appropriate to do so.
  // Build selector `+linux`.
  export fn get_keyring_id(key: serial, create: bool) (serial | error);

  // Replace the session keyring this process subscribes to with a new session
  // keyring using the given name, or, given an empty string, "_ses".
  // Build selector `+linux`.
  export fn join_session_keyring(name: str) (serial | error | nomem);

  // Update a key's payload.
  // Build selector `+linux`.
  export fn update(id: serial, payload: []u8) (void | error);

  // Revoke the key with the provided ID.
  // Build selector `+linux`.
  export fn revoke(id: serial) (void | error);

  // Reads the payload from a key, returning the size of the key data. The
  // provided buffer may be empty to probe the key size without reading.
  // Build selector `+linux`.
  export fn read(id: serial, buf: []u8) (size | error);

  // Changes the user and group ownership of the key.
  // Build selector `+linux`.
  export fn chown(id: serial, uid: uint, gid: uint) (void | error);

  // Changes the permissions mask of the key.
  // Build selector `+linux`.
  export fn setperm(id: serial, perm: perm) (void | error);

  // Moves a secret key from one keyring to another.
  // Build selector `+linux`.
  export fn move(id: serial, from_ring_id: serial, to_ring_id: serial, flags: uint) (void | error);

  // Adds a secret key to a keyring.
  // Build selector `+linux`.
  export fn link(keyring: serial, key: serial) (void | error);

  // Removes a secret key from a keyring.
  // Build selector `+linux`.
  export fn unlink(keyring: serial, key: serial) (void | error);

  // Sets the timeout on a secret key, such that it will be removed from the
  // keyring once expired. Setting the timeout to zero cancels the expiration.
  // Build selector `+linux`.
  export fn set_timeout(key: serial, seconds: uint) (void | error);

  // Converts an `error` into a human-friendly string.
  // Build selector `+linux`.
  export fn strerror(err: error) const str;

}
