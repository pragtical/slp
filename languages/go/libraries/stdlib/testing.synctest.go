// Package synctest provides support for testing concurrent code.
package synctest // import "testing/synctest"

// Test executes f in a new bubble.
func Test(t *testing.T, f func(*testing.T))

// Wait blocks until every goroutine within the current bubble, other than the current goroutine, is durably blocked.
func Wait()

// Sleep blocks until the current bubble's clock has advanced by the duration of d and every goroutine within the current bubble, other than the current goroutine, is durably blocked.
func Sleep(d time.Duration)
