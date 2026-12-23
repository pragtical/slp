# Pattern match on `Pix{color: U32}`, `Qua{tl: Image, tr: Image, bl: Image, br: Image}`.
type Image is Data:

# Returns `Unit`. Call as `Image.sink(img)`.
def Image.sink(img: Image) -> Unit:

# Returns `Unit`. Call as `Image.drop.join(a, b, c, d)`.
def Image.drop.join(a: Unit, b: Unit, c: Unit, d: Unit) -> Unit:

# Forks k levels, then a dead parameter sinks the rest in one loop.
def Image.free(+k: Nat, img: Image) -> Unit:

# Returns `Unit`. Call as `Image.drop(img)`.
def Image.drop(img: Image) -> Unit:
