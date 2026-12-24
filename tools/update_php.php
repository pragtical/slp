<?php
// Refresh the declaration-only interfaces with php -n tools/update_php.php /path/to/doc-en.
// Reflection reads internal symbols only. Never include or run the output.
$directory = __DIR__ . '/../languages/php/libraries/stdlib';
if (!is_dir($directory) && !mkdir($directory, 0777, true)) {
    throw new RuntimeException("Cannot create $directory");
}

$docs = [
    'array_filter' => 'Keep the entries that pass `$callback`. Original keys are preserved.',
    'array_map' => 'Call `$callback` on corresponding elements of the arrays.\n\nA single input array keeps its keys.',
    'count' => 'Count the elements of an array or an object implementing `Countable`.',
    'file_get_contents' => 'Read a file into a string. Check for failure with `=== false` to distinguish an empty file.',
    'json_decode' => 'Decode JSON. Set `$associative` to **true** to get arrays for JSON objects.',
    'json_encode' => 'Encode a value as JSON. Use `JSON_THROW_ON_ERROR` to report encoding errors as exceptions.',
    'str_contains' => 'Check for a case-sensitive substring. An empty needle always matches.',
    'str_repeat' => 'Repeat `$string` the requested number of times.\n\n**Example**\n\n`str_repeat("ab", 3)` produces `"ababab"`.',
    'str_replace' => 'Replace all occurrences of the search values. Use `$count` to obtain the number of replacements.',
    'strlen' => 'Return the length in **bytes**. To count characters use `mb_strlen` with the correct encoding.',
    'strpos' => 'Find the byte offset of the first match. Compare with `!== false` because zero is a valid offset.',
];

/**
 * Extract text from a manual fragment. Treat the manual as data and
 * never resolve external entities.
 *
 * @param DOMNode|null $node
 */
function plainText(?DOMNode $node): string {
    if (!$node) return '';
    $text = '';
    foreach ($node->childNodes as $part) {
        if ($part instanceof DOMText) {
            $text .= $part->textContent;
        } elseif ($part instanceof DOMElement) {
            $value = plainText($part);
            if (in_array($part->localName, ['parameter', 'literal', 'constant', 'function',
                'methodname', 'classname', 'type', 'code', 'varname'], true)) {
                $value = $value !== '' ? "`$value`" : '';
            }
            $text .= $value;
        }
    }
    return preg_replace('/\s+/u', ' ', $text);
}

/**
 * Produce a length-limited summary safe to include in a PHPDoc block.
 *
 * @param DOMNode|null $node
 * @param int $limit
 */
function summary(?DOMNode $node, int $limit = 320): string {
    $text = trim(plainText($node));
    if (strlen($text) > $limit) {
        $end = strrpos(substr($text, 0, $limit), '. ');
        if ($end === false) return '';
        $text = substr($text, 0, $end + 1);
    }
    if (preg_match('/^(?:The|A |An |Returns? )?\s*[.,]?$/i', $text)) return '';
    return str_replace('*/', '* /', $text);
}

/**
 * Collect keyword spellings from the tokenizer appendix's table.
 * The rest of the manual describes tokens by constant name.
 *
 * @param DOMXPath $x
 */
function tokenDescriptions(DOMXPath $x): array {
    $descriptions = [];
    $examples = [
        'T_COMMENT' => 'a line or block comment without PHPDoc markup',
        'T_DOC_COMMENT' => 'a PHPDoc block starting with `/**`',
        'T_BAD_CHARACTER' => 'a control byte below ASCII 32 other than tab, line feed or carriage return',
        'T_OPEN_TAG' => 'the opening `<?php` tag and its following whitespace',
        'T_OPEN_TAG_WITH_ECHO' => 'the short echo tag `<?=`',
        'T_CLOSE_TAG' => 'the closing `?>` tag',
        'T_END_HEREDOC' => 'the closing identifier of a heredoc or nowdoc',
        'T_START_HEREDOC' => 'the opening line of a heredoc or nowdoc',
        'T_INLINE_HTML' => 'text outside the PHP tags',
        'T_WHITESPACE' => 'a run of spaces, tabs or line breaks',
        'T_DOUBLE_CAST' => 'a `(double)` or `(float)` cast',
        'T_STRING' => 'an identifier such as a function name or a class name',
        'T_ENCAPSED_AND_WHITESPACE' => 'literal text between interpolated expressions in a string',
        'T_AMPERSAND_FOLLOWED_BY_VAR_OR_VARARG' => '`&` followed by a variable or variadic parameter',
        'T_AMPERSAND_NOT_FOLLOWED_BY_VAR_OR_VARARG' => '`&` without a following variable or variadic parameter',
    ];
    foreach ($x->query('//d:tbody/d:row') as $row) {
        $name = trim($x->query('d:entry[1]/d:constant', $row)->item(0)?->textContent ?? '');
        if (!str_starts_with($name, 'T_')) continue;
        $example = trim($x->query('d:entry[2]', $row)->item(0)?->textContent ?? '');
        $label = $examples[$name] ?? ($example === '' ? null : "`$example`");
        if (!$label) continue;
        $descriptions['constant:'.$name] = 'Token for '.$label.'. Test with `$token->is('.$name.')` after `PhpToken::tokenize($code)`.';
    }
    return $descriptions;
}

/**
 * Read the local manual and group descriptions by declaration name.
 *
 * @param string $root
 */
function manual(string $root): array {
    $entries = [];
    foreach (['reference', 'language', 'appendices', 'features'] as $folder) {
        $files = new RecursiveIteratorIterator(new RecursiveDirectoryIterator("$root/$folder"));
        foreach ($files as $file) {
            if ($file->getExtension() !== 'xml') continue;
            $xml = file_get_contents($file->getPathname());
            if (!str_contains($xml, '<refname>') && !str_contains($xml, '<partintro>')
                && !str_contains($xml, '<constant>')) continue;
            $xml = preg_replace_callback('/&([\w.-]+);/', static function ($m) {
                return match ($m[1]) {
                    'lt', 'gt', 'amp', 'quot', 'apos' => $m[0],
                    'null', 'true', 'false', 'array', 'object', 'string', 'int', 'bool', 'float',
                    'integer', 'resource', 'callable' => '<literal>'.$m[1].'</literal>',
                    'return.success' => 'Returns true on success or false on failure.',
                    'return.falseforfailure' => 'Returns false on failure.',
                    'alias' => 'Alias of',
                    default => '',
                };
            }, $xml);
            $doc = new DOMDocument();
            if (!$doc->loadXML($xml, LIBXML_NONET | LIBXML_NOERROR | LIBXML_NOWARNING)) continue;
            $x = new DOMXPath($doc);
            $x->registerNamespace('d', 'http://docbook.org/ns/docbook');
            $first = static fn($path) => $x->query($path)->item(0);
            $id = $doc->documentElement->getAttribute('xml:id');
            if ($id === 'tokens') $entries += tokenDescriptions($x);
            foreach ($x->query('//d:varlistentry[d:term/d:constant]') as $item) {
                $help = summary($x->query('d:listitem/*[self::d:para or self::d:simpara]', $item)->item(0));
                if (!$help) continue;
                foreach ($x->query('d:term/d:constant', $item) as $key) {
                    $entries['constant:'.trim($key->textContent)] ??= $help;
                }
            }
            $info = ['summary' => summary($first('//d:refpurpose')), 'link' => $id];
            $names = $x->query('//d:refnamediv/d:refname');
            if (!$names->length) {
                $name = $first('/*/d:titleabbrev')?->textContent;
                if (!$name) continue;
                $info['summary'] = summary($first('//d:partintro/d:section[1]/d:para[1]'));
                $owner = strtolower(trim($name));
                $entries[$owner] = $info;
                foreach ($x->query('//d:partintro//d:varlistentry[d:term/d:varname]') as $item) {
                    $help = summary($x->query('d:listitem/*[self::d:para or self::d:simpara]', $item)->item(0));
                    if (!$help) continue;
                    foreach ($x->query('d:term/d:varname', $item) as $property) {
                        $key = ltrim(trim($property->textContent), '$');
                        $entries['property:'.$owner.'::'.$key] = $help;
                    }
                }
                continue;
            }
            foreach ($x->query('//d:refsect1[@role="parameters"]//d:varlistentry') as $item) {
                $param = $x->query('d:term/d:parameter', $item)->item(0);
                if (!$param) continue;
                $info['params'][trim($param->textContent)] = summary(
                    $x->query('d:listitem/*[self::d:para or self::d:simpara]', $item)->item(0)
                );
            }
            $info['return'] = summary($first('//d:refsect1[@role="returnvalues"]/*[self::d:para or self::d:simpara]'));
            foreach ($names as $name) {
                $entries[strtolower(trim($name->textContent))] = $info;
            }
        }
    }
    return $entries;
}

/**
 * Build documentation for the reflected class or callable.
 *
 * @param ReflectionFunctionAbstract|ReflectionClass $symbol
 */
function documentation(ReflectionFunctionAbstract|ReflectionClass $symbol): string {
    global $entries, $docs;
    $key = strtolower(($symbol instanceof ReflectionMethod ? $symbol->class.'::' : '').$symbol->name);
    $entry = $entries[$key] ?? [];
    $fallback = [
        'clone' => 'Copy an object and apply the supplied property changes.',
        '__serialize' => 'Return the state to save when serializing this object.',
        '__unserialize' => 'Restore the object from the array returned by `__serialize()`.',
        '__wakeup' => 'Restore internal state after deserialization.',
        '__invoke' => 'Call the closure with the supplied arguments.',
        '__debuginfo' => 'Return the information displayed by `var_dump()`.',
        '__set_state' => 'Reconstruct the object from its exported state.',
        '__tostring' => 'Format this reflection object for display.',
        'getiterator' => 'Iterate through the dates in this period.',
        'accept' => 'Test whether the current entry matches the recursive iterator filter.',
        'cases' => 'Return the enum cases in declaration order.',
        'from' => 'Look up a case by backing value. An unknown value raises `ValueError`.',
        'tryfrom' => 'Look up a case by backing value, returning `null` if there is no match.',
    ];
    $summary = str_replace('\n', "\n", $docs[$key] ?? (($entry['summary'] ?? '') ?: ($fallback[strtolower($symbol->name)] ?? '')));
    if ($symbol instanceof ReflectionFunctionAbstract && $symbol->isDeprecated()) {
        $notice = $symbol->getAttributes(Deprecated::class)[0] ?? null;
        $args = $notice?->getArguments() ?? [];
        $since = $args['since'] ?? $args[1] ?? null;
        $reason = $args['message'] ?? $args[0] ?? '';
        $summary = trim('**Deprecated'.($since ? ' since '.$since : '').'.** '.$reason."\n".$summary);
    }
    $lines = $summary ? explode("\n", $summary) : [];
    if ($symbol instanceof ReflectionFunctionAbstract) {
        foreach ($symbol->getParameters() as $param) {
            $text = $entry['params'][$param->name] ?? '';
            if ($text !== '') {
                $type = $param->getType() ?? 'mixed';
                $lines[] = "@param $type \$$param->name $text";
            }
        }
        $type = $symbol->getReturnType() ?? $symbol->getTentativeReturnType();
        if (!empty($entry['return'])) {
            $type ??= 'mixed';
            $lines[] = "@return $type ".$entry['return'];
        }
    }
    if (!empty($entry['link'])) {
        $lines[] = '@link https://www.php.net/manual/en/'.$entry['link'].'.php';
    }
    if (!$lines) {
        fwrite(STDERR, "No manual entry for $key\n");
        return '';
    }
    $comment = "/**\n";
    foreach ($lines as $line) {
        $wrapped = str_starts_with($line, '@link ') ? $line : wordwrap($line, 95, "\n *     ");
        $comment .= ' *'.($line === '' ? '' : ' '.$wrapped)."\n";
    }
    return $comment." */\n";
}

if (!isset($argv[1]) || !is_file($argv[1].'/bookinfo.xml')) {
    exit("Usage: php -n tools/update_php.php /path/to/doc-en\n");
}
$entries = manual($argv[1]);
if (count($entries) < 1000) throw new RuntimeException('Incomplete PHP manual');

/**
 * Render a signature with its modifiers and a suitable empty body.
 *
 * @param ReflectionFunctionAbstract $function
 * @param bool $interface
 */
function declaration(ReflectionFunctionAbstract $function, bool $interface = false): string {
    $params = [];
    foreach ($function->getParameters() as $param) {
        $label = $param->hasType() ? $param->getType().' ' : '';
        $label .= ($param->isPassedByReference() ? '&' : '').($param->isVariadic() ? '...' : '').'$'.$param->name;
        if ($param->isDefaultValueAvailable()) {
            $value = $param->getDefaultValue();
            $label .= ' = '.($param->isDefaultValueConstant() ? $param->getDefaultValueConstantName()
                : (is_array($value) ? '[]' : var_export($value, true)));
        } elseif ($param->isOptional() && !$param->isVariadic()) {
            $label .= ' = null';
        }
        $params[] = $label;
    }
    $prefix = '';
    if ($function instanceof ReflectionMethod) {
        $prefix = 'public '.($function->isStatic() ? 'static ' : '');
    }
    $type = $function->getReturnType() ?? $function->getTentativeReturnType();
    return $prefix.'function '.$function->getShortName().'('.implode(', ', $params).')'
        .($type ? ': '.$type : '').($interface ? ';' : ' {}');
}

// Run with -n to include the runtime's bundled extensions without
// loading any configured third-party modules. Keep machine values private.
$extensions = array_map('strtolower', get_loaded_extensions());
$rows = [];
$streams = [
    'STDIN' => 'Read from the PHP CLI input stream. Use `fgets(STDIN)` for one line and test for `false` at end of input.',
    'STDOUT' => 'Write normal CLI output with `fwrite(STDOUT, $text)`. Add `PHP_EOL` explicitly for a line break.',
    'STDERR' => 'Send diagnostics to the CLI error stream with `fwrite(STDERR, $message . PHP_EOL)` so piped output stays clean.',
];
foreach (get_defined_constants(true) as $extension => $values) {
    $extension = strtolower($extension);
    if (!in_array($extension, $extensions, true)) continue;
    foreach ($values as $key => $value) {
        $separator = strrpos($key, '\\');
        $namespace = $separator === false ? '' : substr($key, 0, $separator);
        $name = $separator === false ? $key : substr($key, $separator + 1);
        if (!preg_match('/^[A-Z_]\w+$/D', $name)) continue;
        $type = is_resource($value) ? 'resource' : get_debug_type($value);
        $help = $streams[$key] ?? $entries['constant:'.$key] ?? '';
        $comment = $help ? " * ".wordwrap($help, 84, "\n * ")."\n" : '';
        $rows[$extension][$namespace][$name] = "/**\n".$comment." * @var $type\n */\nconst $name = UNKNOWN;";
    }
}

// Server-provided entries are optional. Header names depend on the request.
$fields = [
    'HTTP_HOST' => 'Host header supplied by the client, possibly including a port. Validate before using it in links.',
    'HTTP_USER_AGENT' => 'Client-provided User-Agent header. It can be missing or spoofed.',
    'HTTP_ACCEPT' => 'Media types the client accepts, possibly with quality weights.',
    'HTTP_ACCEPT_LANGUAGE' => 'Language preferences supplied in Accept-Language.',
    'HTTP_ACCEPT_ENCODING' => 'Content encodings the client accepts.',
    'HTTP_REFERER' => 'Optional referring URL. Never rely on it for access control.',
    'HTTP_ORIGIN' => 'Origin supplied by the client for this request, if present.',
    'HTTP_COOKIE' => 'Raw Cookie header. Use `$_COOKIE` for parsed values.',
    'HTTP_AUTHORIZATION' => 'Authorization header, when forwarded by the web server. Avoid logging credentials.',
    'HTTP_X_FORWARDED_FOR' => 'Forwarded addresses. Trust only the entries set by a configured trusted proxy.',
    'HTTP_X_FORWARDED_PROTO' => 'Original scheme reported by a proxy. Validate the proxy before trusting it.',
    'HTTP_X_REQUESTED_WITH' => 'Optional request marker sometimes set to `XMLHttpRequest`.',
    'HTTP_CONNECTION' => 'Connection options sent with the request, if available.',
    'CONTENT_TYPE' => 'Request body media type, possibly followed by charset or boundary parameters.',
    'CONTENT_LENGTH' => 'Request body size in bytes, when supplied by the server.',
    'REQUEST_SCHEME' => 'Request scheme provided by some servers, such as `https`.',
];
$xml = file_get_contents($argv[1].'/language/predefined/variables/server.xml');
$doc = new DOMDocument();
$doc->loadXML(preg_replace('/&[\w.-]+;/', '', $xml), LIBXML_NONET);
foreach ($doc->getElementsByTagName('varlistentry') as $entry) {
    $key = trim($entry->getElementsByTagName('term')->item(0)->textContent, " \n\r\t'");
    if (!preg_match('/^\w+$/D', $key)) continue;
    $help = summary($entry->getElementsByTagName('simpara')->item(0), 480);
    $fields[$key] = $help ?: summary($entry->getElementsByTagName('listitem')->item(0), 600);
}
ksort($fields);
$server = <<<'STUB'
/**
 * Request headers, script metadata and server environment. Keys depend on
 * the SAPI. Check `$_SERVER['REQUEST_METHOD'] ?? null` before using it.
 * @var array
 */
$_SERVER = [
STUB;
foreach ($fields as $key => $help) {
    if ($help) $server .= "\n    /** $help */";
    $server .= "\n    '$key' => null,";
}
$rows['server']['']['_SERVER'] = $server."\n];";

foreach (get_defined_functions()['internal'] as $key) {
    $fn = new ReflectionFunction($key);
    if (!in_array(strtolower($fn->getExtensionName()), $extensions)) {
        continue;
    }
    $comment = documentation($fn);
    $rows[strtolower($fn->getExtensionName())][$fn->getNamespaceName()][$key] = $comment.declaration($fn);
}

foreach (array_merge(get_declared_classes(), get_declared_interfaces()) as $key) {
    $class = new ReflectionClass($key);
    $extension = strtolower($class->getExtensionName());
    if (!$class->isInternal() || !in_array($extension, $extensions)) {
        continue;
    }
    if ($class->name !== $key) {
        // Reflection returns the original declaration for an alias.
        if ($key === 'dom\\domexception') {
            $rows[$extension]['Dom']['DOMException'] =
                "/**\n * Alias of \\DOMException. Catch it around operations on a Dom\\Document.\n */\nclass DOMException extends \\DOMException {}";
        }
        continue;
    }
    $name = $class->getShortName();
    $header = ($class->isInterface() ? 'interface ' : 'class ').$name;
    if ($parent = $class->getParentClass()) {
        $header .= ' extends '.($class->inNamespace() ? '\\' : '').$parent->name;
    }
    $members = [];
    foreach ($class->getReflectionConstants(ReflectionClassConstant::IS_PUBLIC) as $constant) {
        if ($constant->getDeclaringClass()->name !== $class->name) continue;
        $type = $constant->getType() ?? get_debug_type($constant->getValue());
        $help = $entries['constant:'.$key.'::'.$constant->name] ?? '';
        $comment = $help ? "     * ".wordwrap($help, 76, "\n     * ")."\n" : '';
        $members[$constant->name] = "    /**\n".$comment."     * @var $type\n     */\n    public const ".$constant->name." = UNKNOWN;";
    }
    foreach ($class->getProperties(ReflectionProperty::IS_PUBLIC) as $prop) {
        if ($prop->class !== $class->name) continue;
        $type = $prop->getType() ?? 'mixed';
        $modifier = $prop->isStatic() ? 'static ' : '';
        $help = $entries['property:'.strtolower($class->name).'::'.$prop->name] ?? '';
        $comment = $help ? "/**\n     * ".wordwrap($help, 76, "\n     * ")."\n     * @var $type\n     */" : "/** @var $type */";
        $members['$'.$prop->name] = "    $comment\n    public ".$modifier.'$'.$prop->name.';';
    }
    foreach ($class->getMethods(ReflectionMethod::IS_PUBLIC) as $method) {
        if ($method->class === $class->name) {
            $item = documentation($method).declaration($method, $class->isInterface());
            $members[$method->name] = '    '.str_replace("\n", "\n    ", $item);
        }
    }
    ksort($members);
    $body = $members ? "\n{\n".implode("\n\n", $members)."\n}" : " {}";
    $rows[$extension][$class->getNamespaceName()][$name] = documentation($class).$header.$body;
}

/**
 * Collect or restore summaries for matching declarations across refreshes.
 * Some manual entries contain only a link, type or XML cross-reference.
 * Keep the new parameter, type and link annotations when restoring prose.
 *
 * @param string $source
 * @param array $summaries
 * @param bool $collect
 */
function mergeSummaries(string $source, array &$summaries, bool $collect): string {
    $namespace = $owner = '';
    $lines = explode("\n", $source);
    $start = null;
    foreach ($lines as $i => $line) {
        $text = trim($line);
        if (str_starts_with($text, '/**')) {
            $start = $i;
            continue;
        }
        if (str_starts_with($text, '*')) continue;
        if (str_starts_with($text, 'namespace ')) {
            $namespace = $text;
            $owner = '';
        } elseif (preg_match('/^(class|interface) (\w+)/', $line, $match)) {
            $owner = $match[2];
        } elseif ($line === '}') {
            $owner = '';
        }
        if (!preg_match('/^(namespace |class |interface |public |function |const |\$)/', $text)) {
            $start = null;
            continue;
        }
        $key = "$namespace\n$owner\n$text";
        $prose = [];
        if ($start !== null) {
            for ($j = $start + 1; $j < $i - 1; $j++) {
                $part = ltrim($lines[$j], " \t*");
                if (str_starts_with($part, '@')) break;
                $prose[] = $lines[$j];
            }
        }
        if ($collect && $prose) {
            $summaries[$key] = implode("\n", $prose);
        } elseif (!$collect && !$prose && isset($summaries[$key])) {
            $indent = substr($line, 0, strlen($line) - strlen(ltrim($line)));
            $summary = $summaries[$key];
            if ($start === null) {
                $lines[$i] = "$indent/**\n$summary\n$indent */\n$line";
            } elseif (str_ends_with($lines[$start], '*/')) {
                $annotation = trim(substr(trim($lines[$start]), 3, -2));
                $lines[$start] = "$indent/**\n$summary\n$indent * $annotation\n$indent */";
            } else {
                $lines[$start] .= "\n$summary";
            }
        }
        $start = null;
    }
    return implode("\n", $lines);
}

foreach ($rows as $extension => $namespaces) {
    $extension = str_replace(" ", "_", $extension);
    ksort($namespaces);
    $source = "<?php\n// Declaration stubs generated with tools/update_php.php. Do not include.\n// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.\n";
    foreach ($namespaces as $namespace => $items) {
        ksort($items);
        if (count($namespaces) > 1 || $namespace !== '') {
            $source .= "\nnamespace".($namespace !== '' ? ' '.$namespace : '')." {\n";
            $source .= implode("\n\n", $items)."\n}\n";
        } else {
            $source .= "\n".implode("\n\n", $items)."\n";
        }
    }
    $file = "$directory/$extension.php";
    if (is_file($file)) {
        $summaries = [];
        mergeSummaries(file_get_contents($file), $summaries, true);
        $source = mergeSummaries($source, $summaries, false);
    }
    if (file_put_contents($file, $source) === false) {
        throw new RuntimeException("Cannot write $extension.php");
    }
}
