// The template package provides constraints and definitions from `text/template`.
// Import with `import "text/template"`.
package template

// Execute executes a Go-style template.
Execute: func(templ: string, data: _) -> string

// HTMLEscape returns the escaped HTML equivalent of the plain text data s.
HTMLEscape: func(s: string) -> string

// JSEscape returns the escaped JavaScript equivalent of the plain text data s.
JSEscape: func(s: string) -> string
