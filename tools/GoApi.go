// Read public Go standard library declarations for the installed target.
// The Go parser reads source text without compiling the package under study.
package main

import (
	"bytes"
	"encoding/json"
	"go/ast"
	"go/build"
	"go/parser"
	"go/printer"
	"go/token"
	"os"
	"path/filepath"
	"regexp"
	"strconv"
	"strings"
)

// symbol holds one public declaration and its directly owned members.
type symbol struct {
	Name        string            `json:"name"`
	Kind        string            `json:"kind"`
	Type        string            `json:"typeref,omitempty"`
	Signature   string            `json:"signature,omitempty"`
	Description string            `json:"description,omitempty"`
	Members     []*symbol         `json:"members,omitempty"`
	Requires    map[string]string `json:"requires,omitempty"`
}

// summary joins the opening paragraph into one line for completion.
func summary(text string) string {
	s := strings.SplitN(text, "\n\n", 2)[0]
	return strings.Join(strings.Fields(s), " ")
}

// describe reads a documentation group, allowing a missing comment.
func describe(g *ast.CommentGroup) string { return summary(g.Text()) }

var iotaWord = regexp.MustCompile(`\biota\b`)

// For undocumented constants retain the SDK's actual value expression and
// the context in which to use it. Never execute target package code.
func constantHelp(pkg, name, typ, value string) string {
	if value == "" || len(value) > 110 || strings.Contains(value, "`") {
		return ""
	}
	if pkg == "syscall" {
		meaning := "Use the symbolic name because the value can vary by target."
		switch {
		case typ == "Errno":
			meaning = "Test a wrapped operating system error with `errors.Is(err, syscall." + name + ")`."
		case typ == "Signal":
			meaning = "Operating system signal. Use the symbolic name because signal numbers can vary by target."
		case strings.HasPrefix(name, "SYS_"):
			meaning = "System call number for `" + strings.ToLower(strings.TrimPrefix(name, "SYS_")) + "`. The number and ABI are target-specific."
		case strings.HasPrefix(name, "AF_"):
			meaning = "Address family for the domain argument of `syscall.Socket`."
		case strings.HasPrefix(name, "O_"):
			meaning = "File open flag. Combine compatible flags with `|` when calling `syscall.Open`."
		case strings.HasPrefix(name, "PROT_"):
			meaning = "Page protection flag for a memory mapping. Combine compatible flags with `|`."
		}
		return meaning + " On " + build.Default.GOOS + "/" + build.Default.GOARCH + " its value is `" + value + "`."
	}
	if typ == "" {
		return ""
	}
	if pkg == "reflect" && typ == "Kind" {
		return "Compare `v.Kind()` with `reflect." + name + "` to distinguish the underlying kind of a value, including named types."
	}
	return "Value `" + value + "` of type `" + typ + "`. Compare against `" + pkg + "." + name + "`."
}

// An embedded field is selected by the unqualified type name, including
// when the type is imported, instantiated or reached through a pointer.
// embeddedName finds the identifier introduced by an embedded type.
func embeddedName(expr ast.Expr) *ast.Ident {
	switch t := expr.(type) {
	case *ast.Ident:
		return t
	case *ast.SelectorExpr:
		return t.Sel
	case *ast.StarExpr:
		return embeddedName(t.X)
	case *ast.IndexExpr:
		return embeddedName(t.X)
	case *ast.IndexListExpr:
		return embeddedName(t.X)
	}
	return nil
}

// main writes declarations from packages available on the selected target.
func main() {
	var records []*symbol
	for _, path := range os.Args[1:] {
		p, err := build.Import(path, "", 0)
		if err != nil {
			panic(err)
		}
		root := &symbol{Name: p.Name, Kind: "module", Description: summary(p.Doc), Requires: map[string]string{"module": path, "statement": "import \"" + path + "\""}}
		types := map[string]*symbol{}
		ensure := func(name string) *symbol {
			if types[name] == nil {
				types[name] = &symbol{Name: name, Kind: "type"}
				root.Members = append(root.Members, types[name])
			}
			return types[name]
		}
		set := token.NewFileSet()
		format := func(node any) string {
			var b bytes.Buffer
			if err := printer.Fprint(&b, set, node); err != nil {
				panic(err)
			}
			return strings.Join(strings.Fields(b.String()), " ")
		}
		function := func(parent *symbol, name string, t *ast.FuncType, doc *ast.CommentGroup) {
			t.TypeParams = nil
			head := strings.TrimPrefix(format(t), "func")
			kind := "method"
			if parent == root {
				kind = "function"
			}
			parent.Members = append(parent.Members, &symbol{Name: name, Kind: kind, Signature: head, Description: describe(doc)})
		}
		for _, file := range append(p.GoFiles, p.CgoFiles...) {
			tree, err := parser.ParseFile(set, filepath.Join(p.Dir, file), nil, parser.ParseComments|parser.SkipObjectResolution)
			if err != nil {
				panic(err)
			}
			for _, decl := range tree.Decls {
				switch d := decl.(type) {
				case *ast.FuncDecl:
					if !d.Name.IsExported() {
						continue
					}
					owner := root
					if d.Recv != nil {
						name := strings.SplitN(strings.TrimPrefix(format(d.Recv.List[0].Type), "*"), "[", 2)[0]
						if !ast.IsExported(name) {
							continue
						}
						owner = ensure(name)
					}
					function(owner, d.Name.Name, d.Type, d.Doc)
				case *ast.GenDecl:
					var previous *ast.ValueSpec
					for ordinal, item := range d.Specs {
						switch x := item.(type) {
						case *ast.TypeSpec:
							if !x.Name.IsExported() {
								continue
							}
							owner := ensure(x.Name.Name)
							owner.Description = describe(x.Doc)
							if owner.Description == "" {
								owner.Description = describe(d.Doc)
							}
							var fields *ast.FieldList
							switch t := x.Type.(type) {
							case *ast.StructType:
								fields = t.Fields
							case *ast.InterfaceType:
								fields = t.Methods
							}
							if fields == nil {
								continue
							}
							for _, f := range fields.List {
								names := f.Names
								_, isStruct := x.Type.(*ast.StructType)
								if isStruct && len(names) == 0 {
									if id := embeddedName(f.Type); id != nil {
										names = []*ast.Ident{id}
									}
								}
								for _, id := range names {
									if !id.IsExported() {
										continue
									}
									if ft, ok := f.Type.(*ast.FuncType); ok && !isStruct {
										function(owner, id.Name, ft, f.Doc)
									} else {
										doc := describe(f.Doc)
										if doc == "" {
											doc = describe(f.Comment)
										}
										if doc == "" && path == "testing" && strings.HasPrefix(owner.Name, "Internal") {
											doc = "Callback invoked by the generated test harness. Define a matching function in a `_test.go` file instead of constructing `" + owner.Name + "` manually."
										}
										if doc == "" && len(f.Names) == 0 {
											doc = "Embedded field `" + format(f.Type) + "`. Access it with `v." + id.Name + "` to select this component explicitly."
										}
										owner.Members = append(owner.Members, &symbol{Name: id.Name, Kind: "field", Type: format(f.Type), Description: doc})
									}
								}
							}
						case *ast.ValueSpec:
							// An omitted expression list repeats the previous list
							// and its type, with iota at the current position.
							spec := x
							if d.Tok == token.CONST && len(x.Values) == 0 && previous != nil {
								spec = previous
							}
							previous = spec
							for position, id := range x.Names {
								if !id.IsExported() {
									continue
								}
								kind := "constant"
								if d.Tok == token.VAR {
									kind = "variable"
								}
								doc := describe(x.Doc)
								if doc == "" {
									doc = describe(x.Comment)
								}
								if doc == "" {
									doc = describe(d.Doc)
								}
								var typ string
								if spec.Type != nil {
									typ = format(spec.Type)
								}
								if d.Tok == token.CONST && position < len(spec.Values) {
									expr := spec.Values[position]
									if cast, ok := expr.(*ast.CallExpr); ok && typ == "" {
										if id, ok := cast.Fun.(*ast.Ident); ok && (id.Name == "Errno" || id.Name == "Signal") {
											typ = id.Name
										}
									}
									if doc == "" {
										value := format(expr)
										if _, literal := expr.(*ast.BasicLit); !literal {
											value = iotaWord.ReplaceAllString(value, strconv.Itoa(ordinal))
										}
										doc = constantHelp(p.Name, id.Name, typ, value)
									}
								}
								root.Members = append(root.Members, &symbol{Name: id.Name, Kind: kind, Type: typ, Description: doc})
							}
						}
					}
				}
			}
		}
		records = append(records, root)
	}
	if err := json.NewEncoder(os.Stdout).Encode(records); err != nil {
		panic(err)
	}
}
