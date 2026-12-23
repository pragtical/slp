# Pattern match on `Tuple{fst: A, snd: B(fst)}`.
type Sigma<a, b, -A: Kind(a), -B: @-x: A -> Kind(b)> is Kind(a <&> b):
