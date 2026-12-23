# Pattern match on `Inl{value: A}`, `Inr{value: B}`.
type Either<a, b, -A: Kind(a), -B: Kind(b)> is Kind(a <&> b):
