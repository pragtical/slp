## Text value. Use the library’s comparison and slicing operations when working with
## substrings.
type string = object
  ## Return the number of elements. The final valid zero-based index of a nonempty sequence
  ## is one less than its length.
  len: int
  ## Add one value to the collection. Use the bulk insertion operation for a sequence.
  proc add(y: string): void
  ## Change the logical length within the reserved address space. Keep the new length within `maxLen`.
  proc setLen(newLen: Natural): void
