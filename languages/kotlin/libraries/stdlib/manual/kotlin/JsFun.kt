package kotlin

/** Implements annotated function in JavaScript and automatically imports is to Wasm. code string must contain JS expression that evaluates to JS function with signature that matches annotated kotlin function */
class JsFun {
}

/** Use `JsFun.code` to obtain `String`. */
val JsFun.code: String
