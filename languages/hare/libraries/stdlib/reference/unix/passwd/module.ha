use unix::passwd;

// Import `unix::passwd` to use these exported functions.
export namespace passwd {

  // Creates a parser for an /etc/groups-formatted file. Use `nextgr` to
  // enumerate the groups, and `groups_finish` to free resources associated with
  // the reader.
  export fn groups_read(in: io::handle) groupreader;

  // Frees resources associated with a `groupreader`.
  export fn groups_finish(rd: *groupreader) void;

  // Reads a Unix-like group entry from a `grreader`. The return value is
  // borrowed from the scanner.
  export fn nextgr(rd: *groupreader) (grent | io::EOF | io::error | invalid);

  // Frees resources associated with a `grent`.
  export fn grent_finish(ent: *grent) void;

  // Frees resources associated with a slice of `grent`s.
  export fn grents_free(ents: []grent) void;

  // Looks up a group by name in a Unix-like group file. It expects a such file at
  // /etc/group. Aborts if that file doesn't exist or is not properly formatted.
  //
  // The user must pass the return value to `grent_finish` to free resources
  // associated with the group.
  //
  // See `nextgr` for low-level parsing API.
  export fn getgroup(name: str) (grent | void | nomem);

  // Looks up a group by ID in a Unix-like group file. It expects a such file at
  // /etc/group. Aborts if that file doesn't exist or is not properly formatted.
  //
  // The user must pass the return value to `grent_finish` to free resources
  // associated with the group.
  //
  // See `nextgr` for low-level parsing API.
  export fn getgid(gid: unix::gid) (grent | void | nomem);

  // Looks up groups by user name in a Unix-like group file. It expects a such
  // file at /etc/group. Aborts if that file doesn't exist or is not properly
  // formatted. The caller must pass the return value to `grents_free`.
  //
  // See `nextgr` for low-level parsing API.
  export fn getgroups(name: str) ([]grent | nomem);

  // Creates a parser for an /etc/passwd-formatted file. Use `nextpw` to
  // enumerate the users, and `users_finish` to free resources associated with
  // the reader.
  export fn users_read(in: io::handle) userreader;

  // Frees resources associated with a `groupreader`.
  export fn users_finish(rd: *userreader) void;

  // Reads a Unix-like password entry from an `io::handle`. The return value is
  // borrowed from the reader.
  export fn nextpw(rd: *userreader) (pwent | io::EOF | io::error | invalid);

  // Frees resources associated with a `pwent`.
  export fn pwent_finish(ent: *pwent) void;

  // Looks up a user by name in a Unix-like password file. It expects a password
  // database file at /etc/passwd. Aborts if that file doesn't exist or is not
  // properly formatted. The return value must be freed with `pwent_finish`.
  //
  // See `nextpw` for low-level parsing API.
  export fn getuser(username: str) (pwent | void | nomem);

  // Looks up a user by ID in a Unix-like password file. It expects a password
  // database file at /etc/passwd. Aborts if that file doesn't exist or is not
  // properly formatted. The return value must be freed with `pwent_finish`.
  //
  // See `nextpw` for low-level parsing API.
  export fn getuid(uid: unix::uid) (pwent | void | nomem);

}
