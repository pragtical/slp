# What a try_ operation answers: Ready{x}, x what its blocking twin answers,
# or Wait{rest} once ms milliseconds pass first (0: at once), rest what did
# not happen (the value or the bytes not sent).
# Pattern match on `Ready{value: A}`, `Wait{rest: R}`.
type Poll<a, b, -A: Kind(a), -R: Kind(b)> is Kind(a <&> b):
