// Package plugin implements loading and symbol resolution of Go plugins.
package plugin // import "plugin"

// Plugin is a loaded Go plugin.
type Plugin struct{}

  // Lookup searches for a symbol named symName in plugin p. A symbol is any exported variable or function. It reports an error if the symbol is not found. It is safe for concurrent use by multiple goroutines.
  func (v Plugin) Lookup(symName string) (Symbol, error)

// Open opens a Go plugin. If a path has already been opened, then the existing *[Plugin] is returned. It is safe for concurrent use by multiple goroutines.
func Open(path string) (*Plugin, error)

// A Symbol is a pointer to a variable or function.
type Symbol struct{}
