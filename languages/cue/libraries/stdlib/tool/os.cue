// Package os defines tasks for retrieving os-related information.
//
// CUE definitions:
// Import with `import "tool/os"`.
package os

// A Value is a value allowed for an environment variable.
// A null value indicates an unset environment variable.
Value: bool | number | *string | null

// Name indicates a valid environment variable name.
Name: !="" & !~"^[$]"

// Setenv is meant to set environment variables, but it is not implemented:
// running it in a command fails. To set environment variables for a
// command run by tool/exec.Run, use its env field.
Setenv: {

  // Use `Setenv._id` with the constraint `"tool/os.Setenv"`.
  _id: "tool/os.Setenv"

}

// Getenv gets and parses the specified environment variables.
Getenv: {

  // Use `Getenv._id` with the constraint `"tool/os.Getenv"`.
  _id: "tool/os.Getenv"

}

// Environ populates a struct with all environment variables.
Environ: {

  // Use `Environ._id` with the constraint `"tool/os.Environ"`.
  _id: "tool/os.Environ"

}

// Clearenv is meant to clear all environment variables, but it is not
// implemented: running it in a command fails.
Clearenv: {

  // Use `Clearenv._id` with the constraint `"tool/os.Clearenv"`.
  _id: "tool/os.Clearenv"

}
