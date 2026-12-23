// Package user allows user account lookups by name or id.
package user // import "os/user"

// Current returns the current user.
func Current() (*User, error)

// Lookup looks up a user by username. If the user cannot be found, the returned error is of type [UnknownUserError].
func Lookup(username string) (*User, error)

// LookupId looks up a user by userid. If the user cannot be found, the returned error is of type [UnknownUserIdError].
func LookupId(uid string) (*User, error)

// LookupGroup looks up a group by name. If the group cannot be found, the returned error is of type [UnknownGroupError].
func LookupGroup(name string) (*Group, error)

// LookupGroupId looks up a group by groupid. If the group cannot be found, the returned error is of type [UnknownGroupIdError].
func LookupGroupId(gid string) (*Group, error)

// User represents a user account.
type User struct{}

  // GroupIds returns the list of group IDs that the user is a member of.
  func (v User) GroupIds() ([]string, error)

  // Uid is the user ID. On POSIX systems, this is a decimal number representing the uid. On Windows, this is a security identifier (SID) in a string format. On Plan 9, this is the contents of /dev/user.
  Uid string

  // Gid is the primary group ID. On POSIX systems, this is a decimal number representing the gid. On Windows, this is a SID in a string format. On Plan 9, this is the contents of /dev/user.
  Gid string

  // Username is the login name.
  Username string

  // Name is the user's real or display name. It might be blank. On POSIX systems, this is the first (or only) entry in the GECOS field list. On Windows, this is the user's display name. On Plan 9, this is the contents of /dev/user.
  Name string

  // HomeDir is the path to the user's home directory (if they have one).
  HomeDir string

// Group represents a grouping of users.
type Group struct{}

  // group ID
  Gid string

  // group name
  Name string

// UnknownUserIdError is returned by [LookupId] when a user cannot be found.
type UnknownUserIdError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v UnknownUserIdError) Error() string

// UnknownUserError is returned by [Lookup] when a user cannot be found.
type UnknownUserError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v UnknownUserError) Error() string

// UnknownGroupIdError is returned by [LookupGroupId] when a group cannot be found.
type UnknownGroupIdError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v UnknownGroupIdError) Error() string

// UnknownGroupError is returned by [LookupGroup] when a group cannot be found.
type UnknownGroupError struct{}

  // Return the error description for display. Use `errors.As` when code needs to inspect the typed error.
  func (v UnknownGroupError) Error() string
