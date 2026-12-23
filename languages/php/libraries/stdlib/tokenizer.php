<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * This class provides an alternative to `token_get_all`.
 * @link https://www.php.net/manual/en/class.phptoken.php
 */
class PhpToken
{
    /**
     * One of the T_* constants, or an ASCII codepoint representing a single-char
     * token.
     * @var int
     */
    public $id;

    /**
     * The starting line number (1-based) of the token.
     * @var int
     */
    public $line;

    /**
     * The starting position (0-based) in the tokenized string (the number of
     * bytes).
     * @var int
     */
    public $pos;

    /**
     * The textual content of the token.
     * @var string
     */
    public $text;

    /**
     * Returns a new PhpToken object
     * @param int $id One of the T_* constants (see ), or an ASCII codepoint representing a
     *     single-char token.
     * @param string $text The textual content of the token.
     * @param int $line The starting line number (1-based) of the token.
     * @param int $pos The starting position (0-based) in the tokenized string (the number of bytes).
     * @link https://www.php.net/manual/en/phptoken.construct.php
     */
    public function __construct(int $id, string $text, int $line = -1, int $pos = -1) {}

    /**
     * Returns the textual content of the token.
     * @return string A textual content of the token.
     * @link https://www.php.net/manual/en/phptoken.tostring.php
     */
    public function __toString(): string {}

    /**
     * Returns the name of the token.
     * @return ?string An ASCII character for single-char tokens, or one of T_* constant names for
     *     known tokens (see ), or `null` for unknown tokens.
     * @link https://www.php.net/manual/en/phptoken.gettokenname.php
     */
    public function getTokenName(): ?string {}

    /**
     * Tells whether the token is of given kind.
     * @param mixed $kind Either a single value to match the token's id or textual content, or an
     *     array thereof.
     * @return bool A boolean value whether the token is of given kind.
     * @link https://www.php.net/manual/en/phptoken.is.php
     */
    public function is($kind): bool {}

    /**
     * Tells whether the token would be ignored by the PHP parser.
     * @return bool A boolean value whether the token would be ignored by the PHP parser (such as
     *     whitespace or comments).
     * @link https://www.php.net/manual/en/phptoken.isignorable.php
     */
    public function isIgnorable(): bool {}

    /**
     * Splits given source into PHP tokens, represented by PhpToken objects.
     * @param string $code The PHP source to parse.
     * @param int $flags Valid flags: `TOKEN_PARSE` - Recognises the ability to use reserved words in
     *     specific contexts.
     * @return array An array of PHP tokens represented by instances of PhpToken or its descendants.
     *     This method returns `static[]` so that PhpToken can be seamlessly extended.
     * @link https://www.php.net/manual/en/phptoken.tokenize.php
     */
    public static function tokenize(string $code, int $flags = 0): array {}
}

/**
 * Recognises the ability to use reserved words in specific contexts.
 * @var int
 */
const TOKEN_PARSE = UNKNOWN;

/**
 * Token for `abstract`. Test with `$token->is(T_ABSTRACT)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ABSTRACT = UNKNOWN;

/**
 * Token for `&` followed by a variable or variadic parameter. Test with
 * `$token->is(T_AMPERSAND_FOLLOWED_BY_VAR_OR_VARARG)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_AMPERSAND_FOLLOWED_BY_VAR_OR_VARARG = UNKNOWN;

/**
 * Token for `&` without a following variable or variadic parameter. Test with
 * `$token->is(T_AMPERSAND_NOT_FOLLOWED_BY_VAR_OR_VARARG)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_AMPERSAND_NOT_FOLLOWED_BY_VAR_OR_VARARG = UNKNOWN;

/**
 * Token for `&=`. Test with `$token->is(T_AND_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_AND_EQUAL = UNKNOWN;

/**
 * Token for `array()`. Test with `$token->is(T_ARRAY)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ARRAY = UNKNOWN;

/**
 * Token for `(array)`. Test with `$token->is(T_ARRAY_CAST)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ARRAY_CAST = UNKNOWN;

/**
 * Token for `as`. Test with `$token->is(T_AS)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_AS = UNKNOWN;

/**
 * Token for `#[`. Test with `$token->is(T_ATTRIBUTE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ATTRIBUTE = UNKNOWN;

/**
 * Token for a control byte below ASCII 32 other than tab, line feed or carriage
 * return. Test with `$token->is(T_BAD_CHARACTER)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_BAD_CHARACTER = UNKNOWN;

/**
 * Token for `&&`. Test with `$token->is(T_BOOLEAN_AND)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_BOOLEAN_AND = UNKNOWN;

/**
 * Token for `||`. Test with `$token->is(T_BOOLEAN_OR)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_BOOLEAN_OR = UNKNOWN;

/**
 * Token for `(bool) or (boolean)`. Test with `$token->is(T_BOOL_CAST)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_BOOL_CAST = UNKNOWN;

/**
 * Token for `break`. Test with `$token->is(T_BREAK)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_BREAK = UNKNOWN;

/**
 * Token for `callable`. Test with `$token->is(T_CALLABLE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CALLABLE = UNKNOWN;

/**
 * Token for `case`. Test with `$token->is(T_CASE)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CASE = UNKNOWN;

/**
 * Token for `catch`. Test with `$token->is(T_CATCH)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CATCH = UNKNOWN;

/**
 * Token for `class`. Test with `$token->is(T_CLASS)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CLASS = UNKNOWN;

/**
 * Token for `__CLASS__`. Test with `$token->is(T_CLASS_C)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CLASS_C = UNKNOWN;

/**
 * Token for `clone`. Test with `$token->is(T_CLONE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CLONE = UNKNOWN;

/**
 * Token for the closing `?>` tag. Test with `$token->is(T_CLOSE_TAG)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CLOSE_TAG = UNKNOWN;

/**
 * Token for `??`. Test with `$token->is(T_COALESCE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_COALESCE = UNKNOWN;

/**
 * Token for `??=`. Test with `$token->is(T_COALESCE_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_COALESCE_EQUAL = UNKNOWN;

/**
 * Token for a line or block comment without PHPDoc markup. Test with
 * `$token->is(T_COMMENT)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_COMMENT = UNKNOWN;

/**
 * Token for `.=`. Test with `$token->is(T_CONCAT_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CONCAT_EQUAL = UNKNOWN;

/**
 * Token for `const`. Test with `$token->is(T_CONST)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CONST = UNKNOWN;

/**
 * Token for `"foo" or 'bar'`. Test with `$token->is(T_CONSTANT_ENCAPSED_STRING)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CONSTANT_ENCAPSED_STRING = UNKNOWN;

/**
 * Token for `continue`. Test with `$token->is(T_CONTINUE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CONTINUE = UNKNOWN;

/**
 * Token for `{$`. Test with `$token->is(T_CURLY_OPEN)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_CURLY_OPEN = UNKNOWN;

/**
 * Token for `--`. Test with `$token->is(T_DEC)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DEC = UNKNOWN;

/**
 * Token for `declare`. Test with `$token->is(T_DECLARE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DECLARE = UNKNOWN;

/**
 * Token for `default`. Test with `$token->is(T_DEFAULT)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DEFAULT = UNKNOWN;

/**
 * Token for `__DIR__`. Test with `$token->is(T_DIR)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DIR = UNKNOWN;

/**
 * Token for `/=`. Test with `$token->is(T_DIV_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DIV_EQUAL = UNKNOWN;

/**
 * Token for `0.12, etc.`. Test with `$token->is(T_DNUMBER)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DNUMBER = UNKNOWN;

/**
 * Token for `do`. Test with `$token->is(T_DO)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DO = UNKNOWN;

/**
 * Token for a PHPDoc block starting with `/**`. Test with `$token->is(T_DOC_COMMENT)`
 * after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DOC_COMMENT = UNKNOWN;

/**
 * Token for `${`. Test with `$token->is(T_DOLLAR_OPEN_CURLY_BRACES)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DOLLAR_OPEN_CURLY_BRACES = UNKNOWN;

/**
 * Token for `=>`. Test with `$token->is(T_DOUBLE_ARROW)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DOUBLE_ARROW = UNKNOWN;

/**
 * Token for a `(double)` or `(float)` cast. Test with `$token->is(T_DOUBLE_CAST)`
 * after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DOUBLE_CAST = UNKNOWN;

/**
 * Token for `::`. Test with `$token->is(T_DOUBLE_COLON)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_DOUBLE_COLON = UNKNOWN;

/**
 * Token for `echo`. Test with `$token->is(T_ECHO)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ECHO = UNKNOWN;

/**
 * Token for `...`. Test with `$token->is(T_ELLIPSIS)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ELLIPSIS = UNKNOWN;

/**
 * Token for `else`. Test with `$token->is(T_ELSE)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ELSE = UNKNOWN;

/**
 * Token for `elseif`. Test with `$token->is(T_ELSEIF)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ELSEIF = UNKNOWN;

/**
 * Token for `empty`. Test with `$token->is(T_EMPTY)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_EMPTY = UNKNOWN;

/**
 * Token for literal text between interpolated expressions in a string. Test with
 * `$token->is(T_ENCAPSED_AND_WHITESPACE)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ENCAPSED_AND_WHITESPACE = UNKNOWN;

/**
 * Token for `enddeclare`. Test with `$token->is(T_ENDDECLARE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ENDDECLARE = UNKNOWN;

/**
 * Token for `endfor`. Test with `$token->is(T_ENDFOR)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ENDFOR = UNKNOWN;

/**
 * Token for `endforeach`. Test with `$token->is(T_ENDFOREACH)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ENDFOREACH = UNKNOWN;

/**
 * Token for `endif`. Test with `$token->is(T_ENDIF)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ENDIF = UNKNOWN;

/**
 * Token for `endswitch`. Test with `$token->is(T_ENDSWITCH)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ENDSWITCH = UNKNOWN;

/**
 * Token for `endwhile`. Test with `$token->is(T_ENDWHILE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ENDWHILE = UNKNOWN;

/**
 * Token for the closing identifier of a heredoc or nowdoc. Test with
 * `$token->is(T_END_HEREDOC)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_END_HEREDOC = UNKNOWN;

/**
 * Token for `enum`. Test with `$token->is(T_ENUM)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ENUM = UNKNOWN;

/**
 * Token for `eval()`. Test with `$token->is(T_EVAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_EVAL = UNKNOWN;

/**
 * Token for `exit or die`. Test with `$token->is(T_EXIT)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_EXIT = UNKNOWN;

/**
 * Token for `extends`. Test with `$token->is(T_EXTENDS)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_EXTENDS = UNKNOWN;

/**
 * Token for `__FILE__`. Test with `$token->is(T_FILE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_FILE = UNKNOWN;

/**
 * Token for `final`. Test with `$token->is(T_FINAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_FINAL = UNKNOWN;

/**
 * Token for `finally`. Test with `$token->is(T_FINALLY)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_FINALLY = UNKNOWN;

/**
 * Token for `fn`. Test with `$token->is(T_FN)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_FN = UNKNOWN;

/**
 * Token for `for`. Test with `$token->is(T_FOR)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_FOR = UNKNOWN;

/**
 * Token for `foreach`. Test with `$token->is(T_FOREACH)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_FOREACH = UNKNOWN;

/**
 * Token for `function`. Test with `$token->is(T_FUNCTION)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_FUNCTION = UNKNOWN;

/**
 * Token for `__FUNCTION__`. Test with `$token->is(T_FUNC_C)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_FUNC_C = UNKNOWN;

/**
 * Token for `global`. Test with `$token->is(T_GLOBAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_GLOBAL = UNKNOWN;

/**
 * Token for `goto`. Test with `$token->is(T_GOTO)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_GOTO = UNKNOWN;

/**
 * Token for `__halt_compiler()`. Test with `$token->is(T_HALT_COMPILER)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_HALT_COMPILER = UNKNOWN;

/**
 * Token for `if`. Test with `$token->is(T_IF)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_IF = UNKNOWN;

/**
 * Token for `implements`. Test with `$token->is(T_IMPLEMENTS)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_IMPLEMENTS = UNKNOWN;

/**
 * Token for `++`. Test with `$token->is(T_INC)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_INC = UNKNOWN;

/**
 * Token for `include`. Test with `$token->is(T_INCLUDE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_INCLUDE = UNKNOWN;

/**
 * Token for `include_once`. Test with `$token->is(T_INCLUDE_ONCE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_INCLUDE_ONCE = UNKNOWN;

/**
 * Token for text outside the PHP tags. Test with `$token->is(T_INLINE_HTML)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_INLINE_HTML = UNKNOWN;

/**
 * Token for `instanceof`. Test with `$token->is(T_INSTANCEOF)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_INSTANCEOF = UNKNOWN;

/**
 * Token for `insteadof`. Test with `$token->is(T_INSTEADOF)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_INSTEADOF = UNKNOWN;

/**
 * Token for `interface`. Test with `$token->is(T_INTERFACE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_INTERFACE = UNKNOWN;

/**
 * Token for `(int) or (integer)`. Test with `$token->is(T_INT_CAST)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_INT_CAST = UNKNOWN;

/**
 * Token for `isset()`. Test with `$token->is(T_ISSET)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_ISSET = UNKNOWN;

/**
 * Token for `==`. Test with `$token->is(T_IS_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_IS_EQUAL = UNKNOWN;

/**
 * Token for `>=`. Test with `$token->is(T_IS_GREATER_OR_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_IS_GREATER_OR_EQUAL = UNKNOWN;

/**
 * Token for `===`. Test with `$token->is(T_IS_IDENTICAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_IS_IDENTICAL = UNKNOWN;

/**
 * Token for `!= or <>`. Test with `$token->is(T_IS_NOT_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_IS_NOT_EQUAL = UNKNOWN;

/**
 * Token for `!==`. Test with `$token->is(T_IS_NOT_IDENTICAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_IS_NOT_IDENTICAL = UNKNOWN;

/**
 * Token for `<=`. Test with `$token->is(T_IS_SMALLER_OR_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_IS_SMALLER_OR_EQUAL = UNKNOWN;

/**
 * Token for `__LINE__`. Test with `$token->is(T_LINE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_LINE = UNKNOWN;

/**
 * Token for `list()`. Test with `$token->is(T_LIST)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_LIST = UNKNOWN;

/**
 * Token for `123, 012, 0x1ac, etc.`. Test with `$token->is(T_LNUMBER)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_LNUMBER = UNKNOWN;

/**
 * Token for `and`. Test with `$token->is(T_LOGICAL_AND)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_LOGICAL_AND = UNKNOWN;

/**
 * Token for `or`. Test with `$token->is(T_LOGICAL_OR)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_LOGICAL_OR = UNKNOWN;

/**
 * Token for `xor`. Test with `$token->is(T_LOGICAL_XOR)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_LOGICAL_XOR = UNKNOWN;

/**
 * Token for `match`. Test with `$token->is(T_MATCH)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_MATCH = UNKNOWN;

/**
 * Token for `__METHOD__`. Test with `$token->is(T_METHOD_C)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_METHOD_C = UNKNOWN;

/**
 * Token for `-=`. Test with `$token->is(T_MINUS_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_MINUS_EQUAL = UNKNOWN;

/**
 * Token for `%=`. Test with `$token->is(T_MOD_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_MOD_EQUAL = UNKNOWN;

/**
 * Token for `*=`. Test with `$token->is(T_MUL_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_MUL_EQUAL = UNKNOWN;

/**
 * Token for `namespace`. Test with `$token->is(T_NAMESPACE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_NAMESPACE = UNKNOWN;

/**
 * Token for `\App\Namespace`. Test with `$token->is(T_NAME_FULLY_QUALIFIED)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_NAME_FULLY_QUALIFIED = UNKNOWN;

/**
 * Token for `App\Namespace`. Test with `$token->is(T_NAME_QUALIFIED)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_NAME_QUALIFIED = UNKNOWN;

/**
 * Token for `namespace\Namespace`. Test with `$token->is(T_NAME_RELATIVE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_NAME_RELATIVE = UNKNOWN;

/**
 * Token for `new`. Test with `$token->is(T_NEW)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_NEW = UNKNOWN;

/**
 * Token for `__NAMESPACE__`. Test with `$token->is(T_NS_C)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_NS_C = UNKNOWN;

/**
 * Token for `\`. Test with `$token->is(T_NS_SEPARATOR)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_NS_SEPARATOR = UNKNOWN;

/**
 * Token for `?->`. Test with `$token->is(T_NULLSAFE_OBJECT_OPERATOR)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_NULLSAFE_OBJECT_OPERATOR = UNKNOWN;

/**
 * Token for `"$a[0]"`. Test with `$token->is(T_NUM_STRING)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_NUM_STRING = UNKNOWN;

/**
 * Token for `(object)`. Test with `$token->is(T_OBJECT_CAST)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_OBJECT_CAST = UNKNOWN;

/**
 * Token for `->`. Test with `$token->is(T_OBJECT_OPERATOR)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_OBJECT_OPERATOR = UNKNOWN;

/**
 * Token for the opening `<?php` tag and its following whitespace. Test with
 * `$token->is(T_OPEN_TAG)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_OPEN_TAG = UNKNOWN;

/**
 * Token for the short echo tag `<?=`. Test with `$token->is(T_OPEN_TAG_WITH_ECHO)`
 * after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_OPEN_TAG_WITH_ECHO = UNKNOWN;

/**
 * Token for `|=`. Test with `$token->is(T_OR_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_OR_EQUAL = UNKNOWN;

/**
 * Token for `::`. Test with `$token->is(T_PAAMAYIM_NEKUDOTAYIM)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PAAMAYIM_NEKUDOTAYIM = UNKNOWN;

/**
 * Token for `|>`. Test with `$token->is(T_PIPE)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PIPE = UNKNOWN;

/**
 * Token for `+=`. Test with `$token->is(T_PLUS_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PLUS_EQUAL = UNKNOWN;

/**
 * Token for `**`. Test with `$token->is(T_POW)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_POW = UNKNOWN;

/**
 * Token for `**=`. Test with `$token->is(T_POW_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_POW_EQUAL = UNKNOWN;

/**
 * Token for `print`. Test with `$token->is(T_PRINT)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PRINT = UNKNOWN;

/**
 * Token for `private`. Test with `$token->is(T_PRIVATE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PRIVATE = UNKNOWN;

/**
 * Token for `private(set)`. Test with `$token->is(T_PRIVATE_SET)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PRIVATE_SET = UNKNOWN;

/**
 * Token for `__PROPERTY__`. Test with `$token->is(T_PROPERTY_C)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PROPERTY_C = UNKNOWN;

/**
 * Token for `protected`. Test with `$token->is(T_PROTECTED)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PROTECTED = UNKNOWN;

/**
 * Token for `protected(set)`. Test with `$token->is(T_PROTECTED_SET)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PROTECTED_SET = UNKNOWN;

/**
 * Token for `public`. Test with `$token->is(T_PUBLIC)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PUBLIC = UNKNOWN;

/**
 * Token for `public(set)`. Test with `$token->is(T_PUBLIC_SET)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_PUBLIC_SET = UNKNOWN;

/**
 * Token for `readonly`. Test with `$token->is(T_READONLY)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_READONLY = UNKNOWN;

/**
 * Token for `require`. Test with `$token->is(T_REQUIRE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_REQUIRE = UNKNOWN;

/**
 * Token for `require_once`. Test with `$token->is(T_REQUIRE_ONCE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_REQUIRE_ONCE = UNKNOWN;

/**
 * Token for `return`. Test with `$token->is(T_RETURN)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_RETURN = UNKNOWN;

/**
 * Token for `<<`. Test with `$token->is(T_SL)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_SL = UNKNOWN;

/**
 * Token for `<<=`. Test with `$token->is(T_SL_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_SL_EQUAL = UNKNOWN;

/**
 * Token for `<=>`. Test with `$token->is(T_SPACESHIP)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_SPACESHIP = UNKNOWN;

/**
 * Token for `>>`. Test with `$token->is(T_SR)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_SR = UNKNOWN;

/**
 * Token for `>>=`. Test with `$token->is(T_SR_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_SR_EQUAL = UNKNOWN;

/**
 * Token for the opening line of a heredoc or nowdoc. Test with
 * `$token->is(T_START_HEREDOC)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_START_HEREDOC = UNKNOWN;

/**
 * Token for `static`. Test with `$token->is(T_STATIC)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_STATIC = UNKNOWN;

/**
 * Token for an identifier such as a function name or a class name. Test with
 * `$token->is(T_STRING)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_STRING = UNKNOWN;

/**
 * Token for `(string)`. Test with `$token->is(T_STRING_CAST)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_STRING_CAST = UNKNOWN;

/**
 * Token for `"${a`. Test with `$token->is(T_STRING_VARNAME)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_STRING_VARNAME = UNKNOWN;

/**
 * Token for `switch`. Test with `$token->is(T_SWITCH)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_SWITCH = UNKNOWN;

/**
 * Token for `throw`. Test with `$token->is(T_THROW)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_THROW = UNKNOWN;

/**
 * Token for `trait`. Test with `$token->is(T_TRAIT)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_TRAIT = UNKNOWN;

/**
 * Token for `__TRAIT__`. Test with `$token->is(T_TRAIT_C)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_TRAIT_C = UNKNOWN;

/**
 * Token for `try`. Test with `$token->is(T_TRY)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_TRY = UNKNOWN;

/**
 * Token for `unset()`. Test with `$token->is(T_UNSET)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_UNSET = UNKNOWN;

/**
 * Token for `(unset)`. Test with `$token->is(T_UNSET_CAST)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_UNSET_CAST = UNKNOWN;

/**
 * Token for `use`. Test with `$token->is(T_USE)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_USE = UNKNOWN;

/**
 * Token for `var`. Test with `$token->is(T_VAR)` after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_VAR = UNKNOWN;

/**
 * Token for `$foo`. Test with `$token->is(T_VARIABLE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_VARIABLE = UNKNOWN;

/**
 * Token for `(void)`. Test with `$token->is(T_VOID_CAST)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_VOID_CAST = UNKNOWN;

/**
 * Token for `while`. Test with `$token->is(T_WHILE)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_WHILE = UNKNOWN;

/**
 * Token for a run of spaces, tabs or line breaks. Test with `$token->is(T_WHITESPACE)`
 * after `PhpToken::tokenize($code)`.
 * @var int
 */
const T_WHITESPACE = UNKNOWN;

/**
 * Token for `^=`. Test with `$token->is(T_XOR_EQUAL)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_XOR_EQUAL = UNKNOWN;

/**
 * Token for `yield`. Test with `$token->is(T_YIELD)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_YIELD = UNKNOWN;

/**
 * Token for `yield from`. Test with `$token->is(T_YIELD_FROM)` after
 * `PhpToken::tokenize($code)`.
 * @var int
 */
const T_YIELD_FROM = UNKNOWN;

/**
 * Split given source into PHP tokens
 * @param string $code The PHP source to parse.
 * @param int $flags Valid flags: `TOKEN_PARSE` - Recognises the ability to use reserved words in
 *     specific contexts.
 * @return array An array of token identifiers. Each individual token identifier is either a
 *     single character (i.e.: `;`, `.`, `>`, `!`, etc...), or a three element array containing the
 *     token index in element 0, the string content of the original token in element 1 and the line
 *     number in element 2.
 * @link https://www.php.net/manual/en/function.token-get-all.php
 */
function token_get_all(string $code, int $flags = 0): array {}

/**
 * Get the symbolic name of a given PHP token
 * @param int $id The token value.
 * @return string The symbolic name of the given `id`, or `UNKNOWN` if no symbolic name is found.
 * @link https://www.php.net/manual/en/function.token-name.php
 */
function token_name(int $id): string {}
