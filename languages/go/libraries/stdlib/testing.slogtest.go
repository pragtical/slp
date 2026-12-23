// Package slogtest implements support for testing implementations of log/slog.Handler.
package slogtest // import "testing/slogtest"

// TestHandler tests a [slog.Handler]. If TestHandler finds any misbehaviors, it returns an error for each, combined into a single error with [errors.Join].
func TestHandler(h slog.Handler, results func() []map[string]any) error

// Run exercises a [slog.Handler] on the same test cases as [TestHandler], but runs each case in a subtest. For each test case, it first calls newHandler to get an instance of the handler under test, then runs the test case, then calls result to get the result. If the test case fails, it calls t.Error.
func Run(t *testing.T, newHandler func(*testing.T) slog.Handler, result func(*testing.T) map[string]any)
