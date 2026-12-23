## Writes and flushes the parameters to the standard output.
proc echo(x: varargs[typed]): void
## Return the number of elements. The final valid zero-based index of a nonempty sequence
## is one less than its length.
proc len(x: openArray[T]): int
## Returns the highest possible value of an ordinal or enum type.
proc high(x: openArray[T]): int
## Returns the lowest possible value of an ordinal or enum type.
proc low(x: openArray[T]): int
## Creates a new sequence of type `seq[T]` with length `len`.
proc newSeq(len: Natural = 0): seq[T]
## Generic `repr` operator for slices that is lifted from the components of `x`.
proc repr(x: T): string
## Read the complete file. For large inputs, prefer incremental reads using a stream.
proc readFile(filename: string): string
## Write the supplied contents to the file, replacing existing contents.
proc writeFile(filename: string, content: string): void
