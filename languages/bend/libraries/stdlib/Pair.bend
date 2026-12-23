# Returns `Type`. Call as `Pair(A, B)`.
def Pair(-A: Type, -B: Type) -> Type:

# Project the left value of the pair.
def Pair.fst(-A: Type, -B: Type, p: A & B) -> A:

# Project the right value of the pair.
def Pair.snd(-A: Type, -B: Type, p: A & B) -> B:
