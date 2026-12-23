// Use `import arrays.diff` for diff support. The module provides `diff`, `DiffChange`, `DiffContext` and `DiffGenStrParam`.
module diff

  // generate_patch generate a diff string of two arrays.
  pub fn (s DiffContext) generate_patch(param DiffGenStrParam) string

  // diff returns the difference of two arrays.
  pub fn diff(a []T, b []T) &DiffContext[T]

  // DiffChange contains one or more deletions or inserts at one position in two arrays.
  pub struct DiffChange {
  pub:

    // position in input a []T
    a int

    // position in input b []T
    b int

    // delete Del elements from input a
    del int

    // insert Ins elements from input b
    ins int
  }
  // Represents diff context in `arrays.diff`. Returned by `diff.diff()`.
  pub struct DiffContext {
  pub:
    // Changes of `DiffContext`. Used by `generate_patch()`.
    changes []DiffChange
  }
  // Represents diff gen string param in `arrays.diff`. Pass to `diff.DiffContext.generate_patch()`.
  pub struct DiffGenStrParam {
  pub:

    // output `@@ -3,4 +3,5 @@` or not
    block_header bool
    // Flag indicating colorful for `DiffGenStrParam`. Used by `generate_patch()`.
    colorful bool

    // how many context lines before/after diff block
    unified int
  }
