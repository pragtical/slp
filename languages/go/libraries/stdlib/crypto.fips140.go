// Package fips140 provides information about the FIPS 140-3 Go Cryptographic Module and FIPS 140-3 mode.
package fips140 // import "crypto/fips140"

// WithoutEnforcement disables strict FIPS 140-3 enforcement while executing f. Calling WithoutEnforcement without strict enforcement enabled (GODEBUG=fips140=only is not set or already inside of a call to WithoutEnforcement) is a no-op.
func WithoutEnforcement(f func())

// Enforced indicates if strict FIPS 140-3 enforcement is enabled. Strict enforcement is enabled when a program is run with GODEBUG=fips140=only and enforcement has not been disabled by a call to [WithoutEnforcement].
func Enforced() bool

// Enabled reports whether the cryptography libraries are operating in FIPS 140-3 mode.
func Enabled() bool

// Version returns the FIPS 140-3 Go Cryptographic Module version (such as "v1.0.0"), as referenced in the Security Policy for the module, if building against a frozen module with GOFIPS140. Otherwise, it returns "latest". If an alias is in use (such as "inprogress") the actual resolved version is returned.
func Version() string
