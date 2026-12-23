<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * URI parsing and comparison support. Choose `Uri\Rfc3986\Uri` for RFC 3986 references
 * or `Uri\WhatWg\Url` for browser-compatible URL processing.
 */
namespace Uri {
/**
 * Signals invalid URI exception during URI processing. Catch the exception to handle
 * invalid input separately.
 * @link https://www.php.net/manual/en/class.uri-invaliduriexception.php
 */
class InvalidUriException extends \Uri\UriException {}

/**
 * Choose whether equality comparisons include the fragment portion of a URI.
 * @link https://www.php.net/manual/en/enum.uri-uricomparisonmode.php
 */
class UriComparisonMode
{
    /**
     * Name of this enum case as written in its declaration. This can differ from the
     * backing value.
     * @var string
     */
    public $name;

    /**
     * Control whether the fragment following `#` participates in URI equality checks.
     * @var Uri\UriComparisonMode
     */
    public const ExcludeFragment = UNKNOWN;

    /**
     * Control whether the fragment following `#` participates in URI equality checks.
     * @var Uri\UriComparisonMode
     */
    public const IncludeFragment = UNKNOWN;

    /**
     * Return the enum cases in declaration order.
     */
    public static function cases(): array {}
}

/**
 * Signals URI error during URI processing. Catch the exception to handle invalid
 * input separately.
 * @link https://www.php.net/manual/en/class.uri-urierror.php
 */
class UriError extends \Error {}

/**
 * Signals URI exception during URI processing. Catch the exception to handle invalid
 * input separately.
 * @link https://www.php.net/manual/en/class.uri-uriexception.php
 */
class UriException extends \Exception {}
}

/**
 * RFC 3986 URI parsing and resolution. Import `Uri\Rfc3986\Uri` to work with generic
 * URI references.
 */
namespace Uri\Rfc3986 {
/**
 * Immutable RFC 3986 URI. Obtain individual components with accessors and use
 * `with...` methods to create a modified copy.
 * @link https://www.php.net/manual/en/class.uri-rfc3986-uri.php
 */
class Uri
{
    /**
     * Construct the Uri object
     * @param string $uri URI to parse.
     * @param ?Uri\Rfc3986\Uri $baseUrl When a `string` is passed, `uri` is applied on `baseUrl`, if
     *     `uri` is a relative reference. If either `null` is passed, or `uri` is a not a relative
     *     reference, then `baseUrl` doesn't have any effect.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.construct.php
     */
    public function __construct(string $uri, ?Uri\Rfc3986\Uri $baseUrl = NULL) {}

    /**
     * Return the internal state of the URI
     * @return array Returns the internal state of the URI as an `array`.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.debuginfo.php
     */
    public function __debugInfo(): array {}

    /**
     * Serialize the Uri object
     * @return array Returns the serialized URI as a `string`.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.serialize.php
     */
    public function __serialize(): array {}

    /**
     * Deserialize the data parameter into a Uri object
     * @param array $data The serialized data as an `array`.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.unserialize.php
     */
    public function __unserialize(array $data): void {}

    /**
     * Check if two URIs are equivalent
     * @param Uri\Rfc3986\Uri $uri URI to compare the current URI against.
     * @param Uri\UriComparisonMode $comparisonMode Whether the fragment component is taken into
     *     account of the comparison (`Uri\UriComparisonMode::IncludeFragment`) or not
     *     (`Uri\UriComparisonMode::ExcludeFragment`). By default, the fragment is excluded.
     * @return bool Returns `true` if the two URIs are equivalent, or `false` otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.equals.php
     */
    public function equals(Uri\Rfc3986\Uri $uri, Uri\UriComparisonMode $comparisonMode = Uri\UriComparisonMode::ExcludeFragment): bool {}

    /**
     * Retrieve the normalized fragment component
     * @return ?string Returns the normalized fragment component as a `string` if the fragment
     *     component exists, `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getfragment.php
     */
    public function getFragment(): ?string {}

    /**
     * Retrieve the normalized host component
     * @return ?string Returns the normalized host component as a `string` if the host component
     *     exists, `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.gethost.php
     */
    public function getHost(): ?string {}

    /**
     * Retrieve the normalized password
     * @return ?string Returns the normalized password as a `string` if the userinfo component
     *     contains a `:` character. An empty string is returned when the userinfo component doesn't
     *     contain a `:` character. `null` is returned when the userinfo component doesn't exist.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getpassword.php
     */
    public function getPassword(): ?string {}

    /**
     * Retrieve the normalized path component
     * @return string Returns the normalized path component as a `string`.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getpath.php
     */
    public function getPath(): string {}

    /**
     * Retrieve the normalized port component
     * @return ?int Returns the normalized port component as an `integer` if the port component
     *     exists, `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getport.php
     */
    public function getPort(): ?int {}

    /**
     * Retrieve the normalized query component
     * @return ?string Returns the normalized query component as a `string` if the query component
     *     exists, `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getquery.php
     */
    public function getQuery(): ?string {}

    /**
     * Retrieve the raw fragment component
     * @return ?string Returns the raw fragment component as a `string` if the fragment component
     *     exists, `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getrawfragment.php
     */
    public function getRawFragment(): ?string {}

    /**
     * Retrieve the raw host component
     * @return ?string Returns the raw host component as a `string` if the host component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getrawhost.php
     */
    public function getRawHost(): ?string {}

    /**
     * Retrieve the raw password
     * @return ?string Returns the raw password as a `string` if the userinfo component contains a `:`
     *     character. An empty string is returned when the userinfo component doesn't contain a `:`
     *     character. `null` is returned when the userinfo component doesn't exist.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getrawpassword.php
     */
    public function getRawPassword(): ?string {}

    /**
     * Retrieve the raw path component
     * @return string Returns the raw path component as a `string`.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getrawpath.php
     */
    public function getRawPath(): string {}

    /**
     * Retrieve the raw query component
     * @return ?string Returns the raw query component as a `string` if the query component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getrawquery.php
     */
    public function getRawQuery(): ?string {}

    /**
     * Retrieve the raw scheme component
     * @return ?string Returns the raw scheme component as a `string` if the scheme component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getrawscheme.php
     */
    public function getRawScheme(): ?string {}

    /**
     * Retrieve the raw userinfo component
     * @return ?string Returns the raw userinfo component as a `string` if the userinfo component
     *     exists, `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getrawuserinfo.php
     */
    public function getRawUserInfo(): ?string {}

    /**
     * Retrieve the raw username
     * @return ?string Returns the raw username as a `string` if the userinfo component exists, `null`
     *     is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getrawusername.php
     */
    public function getRawUsername(): ?string {}

    /**
     * Retrieve the normalized scheme component
     * @return ?string Returns the normalized scheme component as a `string` if the scheme component
     *     exists, `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getscheme.php
     */
    public function getScheme(): ?string {}

    /**
     * Retrieve the normalized userinfo component
     * @return ?string Returns the normalized userinfo component as a `string` if the userinfo
     *     component exists, `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getuserinfo.php
     */
    public function getUserInfo(): ?string {}

    /**
     * Retrieve the normalized username
     * @return ?string Returns the normalized username as a `string` if the userinfo component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.getusername.php
     */
    public function getUsername(): ?string {}

    /**
     * Parse a URI
     * @param string $uri URI to parse.
     * @param ?Uri\Rfc3986\Uri $baseUrl When a `string` is passed, `uri` is applied on `baseUrl`, if
     *     `uri` is a relative reference. If either `null` is passed, or `uri` is a not a relative
     *     reference, then `baseUrl` doesn't have any effect.
     * @return ?static Returns a `Uri\Rfc3986\Uri` instance on success, or `null` on failure.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.parse.php
     */
    public static function parse(string $uri, ?Uri\Rfc3986\Uri $baseUrl = NULL): ?static {}

    /**
     * Resolve a URI with the current object as the base URI
     * @param string $uri A URI to apply on the current object.
     * @return static A new `Uri\Rfc3986\Uri` instance.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.resolve.php
     */
    public function resolve(string $uri): static {}

    /**
     * Recompose the raw URI
     * @return string Returns the recomposed raw URI as a `string`.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.torawstring.php
     */
    public function toRawString(): string {}

    /**
     * Recompose the normalized URI
     * @return string Returns the recomposed normalized URI as a `string`.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.tostring.php
     */
    public function toString(): string {}

    /**
     * Modify the fragment component
     * @param ?string $fragment New fragment component.
     * @return static The modified `Uri\Rfc3986\Uri` instance.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.withfragment.php
     */
    public function withFragment(?string $fragment): static {}

    /**
     * Modify the host component
     * @param ?string $host New host component.
     * @return static The modified `Uri\Rfc3986\Uri` instance.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.withhost.php
     */
    public function withHost(?string $host): static {}

    /**
     * Modify the path component
     * @param string $path New path component.
     * @return static The modified `Uri\Rfc3986\Uri` instance.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.withpath.php
     */
    public function withPath(string $path): static {}

    /**
     * Modify the port component
     * @param ?int $port New port component.
     * @return static The modified `Uri\Rfc3986\Uri` instance.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.withport.php
     */
    public function withPort(?int $port): static {}

    /**
     * Modify the query component
     * @param ?string $query New query component.
     * @return static The modified `Uri\Rfc3986\Uri` instance.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.withquery.php
     */
    public function withQuery(?string $query): static {}

    /**
     * Modify the scheme component
     * @param ?string $scheme New scheme component.
     * @return static The modified `Uri\Rfc3986\Uri` instance.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.withscheme.php
     */
    public function withScheme(?string $scheme): static {}

    /**
     * Modify the userinfo component
     * @param ?string $userinfo New userinfo component.
     * @return static The modified `Uri\Rfc3986\Uri` instance.
     * @link https://www.php.net/manual/en/uri-rfc3986-uri.withuserinfo.php
     */
    public function withUserInfo(?string $userinfo): static {}
}
}

/**
 * WHATWG URL handling. Use `Uri\WhatWg\Url` to work with web URLs and inspect
 * `UrlValidationError` for recoverable parsing problems.
 */
namespace Uri\WhatWg {
/**
 * Signals invalid URL exception during URI processing. Catch the exception to handle
 * invalid input separately.
 * @link https://www.php.net/manual/en/class.uri-whatwg-invalidurlexception.php
 */
class InvalidUrlException extends \Uri\InvalidUriException
{
    /**
     * An `array` of `Uri\WhatWg\UrlValidationError` objects.
     * @var array
     */
    public $errors;

    /**
     * Construct an InvalidUrlException object
     * @param string $message Exception message.
     * @param array $errors An `array` of `Uri\WhatWg\UrlValidationError` objects.
     * @param int $code Exception code.
     * @param ?Throwable $previous The previous exception used for exception chaining.
     * @link https://www.php.net/manual/en/uri-whatwg-invalidurlexception.construct.php
     */
    public function __construct(string $message = '', array $errors = [], int $code = 0, ?Throwable $previous = NULL) {}
}

/**
 * Parse a URL according to the WHATWG URL standard. Inspect validation errors when
 * the parser accepts and normalizes noncanonical input.
 * @link https://www.php.net/manual/en/class.uri-whatwg-url.php
 */
class Url
{
    /**
     * Construct the Url object
     * @param string $uri A URL string to parse, for instance `https://example.com/foo`. A
     *     relative-URL string such as `/foo` is only accepted when `baseUrl` is given.
     * @param ?Uri\WhatWg\Url $baseUrl When a `string` is passed, `uri` is applied on `baseUrl`, if
     *     `uri` is a relative-URL string. If either `null` is passed, or `uri` is a not a relative-URL
     *     string, then `baseUrl` doesn't have any effect.
     * @param mixed $softErrors An `array` to pass a list of `Uri\WhatWg\UrlValidationError` instances
     *     by reference to provide extended information about the errors triggered during parsing.
     * @link https://www.php.net/manual/en/uri-whatwg-url.construct.php
     */
    public function __construct(string $uri, ?Uri\WhatWg\Url $baseUrl = NULL, &$softErrors = NULL) {}

    /**
     * Return the internal state of the URL
     * @return array Returns the internal state of the URL as an `array`.
     * @link https://www.php.net/manual/en/uri-whatwg-url.debuginfo.php
     */
    public function __debugInfo(): array {}

    /**
     * Serialize the Url object
     * @return array Returns the serialized URL as an `array`.
     * @link https://www.php.net/manual/en/uri-whatwg-url.serialize.php
     */
    public function __serialize(): array {}

    /**
     * Deserialize the array from the data parameter into a Url object
     * @param array $data The serialized data as an `array`.
     * @link https://www.php.net/manual/en/uri-whatwg-url.unserialize.php
     */
    public function __unserialize(array $data): void {}

    /**
     * Check if two URLs are equivalent
     * @param Uri\WhatWg\Url $url URL to compare the current URL against.
     * @param Uri\UriComparisonMode $comparisonMode Whether the fragment component is taken into
     *     account of the comparison (`Uri\UriComparisonMode::IncludeFragment`) or not
     *     (`Uri\UriComparisonMode::ExcludeFragment`). By default, the fragment is excluded.
     * @return bool Returns `true` if the two URLs are equivalent, or `false` otherwise.
     * @link https://www.php.net/manual/en/uri-whatwg-url.equals.php
     */
    public function equals(Uri\WhatWg\Url $url, Uri\UriComparisonMode $comparisonMode = Uri\UriComparisonMode::ExcludeFragment): bool {}

    /**
     * Retrieve the host component as an ASCII `string`
     * @return ?string Returns the host component as an ASCII `string` if the host component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-whatwg-url.getasciihost.php
     */
    public function getAsciiHost(): ?string {}

    /**
     * Retrieve the fragment component
     * @return ?string Returns the fragment component as a `string` if the fragment component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-whatwg-url.getfragment.php
     */
    public function getFragment(): ?string {}

    /**
     * Retrieve the password component
     * @return ?string Returns the password component as a `string` if the password component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-whatwg-url.getpassword.php
     */
    public function getPassword(): ?string {}

    /**
     * Retrieve the path component
     * @return string Returns the path component as a `string`.
     * @link https://www.php.net/manual/en/uri-whatwg-url.getpath.php
     */
    public function getPath(): string {}

    /**
     * Retrieve the port component
     * @return ?int Returns the port component as an `integer` if the port component exists, `null` is
     *     returned otherwise.
     * @link https://www.php.net/manual/en/uri-whatwg-url.getport.php
     */
    public function getPort(): ?int {}

    /**
     * Retrieve the query component
     * @return ?string Returns the query component as a `string` if the query component exists, `null`
     *     is returned otherwise.
     * @link https://www.php.net/manual/en/uri-whatwg-url.getquery.php
     */
    public function getQuery(): ?string {}

    /**
     * Retrieve the scheme component
     * @return string Returns the scheme component as a `string` if the scheme component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-whatwg-url.getscheme.php
     */
    public function getScheme(): string {}

    /**
     * Retrieve the host component as an Unicode `string`
     * @return ?string Returns the host component as a Unicode `string` if the host component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-whatwg-url.getunicodehost.php
     */
    public function getUnicodeHost(): ?string {}

    /**
     * Retrieve the username component
     * @return ?string Returns the username component as a `string` if the username component exists,
     *     `null` is returned otherwise.
     * @link https://www.php.net/manual/en/uri-whatwg-url.getusername.php
     */
    public function getUsername(): ?string {}

    /**
     * Parse a URL
     * @param string $uri A URL string to parse, for instance `https://example.com/foo`. A
     *     relative-URL string such as `/foo` is only accepted when `baseUrl` is given.
     * @param ?Uri\WhatWg\Url $baseUrl When a `string` is passed, `uri` is applied on `baseUrl`, if
     *     `uri` is a relative-URL string. If either `null` is passed, or `uri` is a not a relative-URL
     *     string, then `baseUrl` doesn't have any effect.
     * @param mixed $errors An `array` to pass a list of `Uri\WhatWg\UrlValidationError` instances by
     *     reference to provide extended information about the errors triggered during parsing.
     * @return ?static Returns a `Uri\WhatWg\Url` instance on success, or `null` on failure.
     * @link https://www.php.net/manual/en/uri-whatwg-url.parse.php
     */
    public static function parse(string $uri, ?Uri\WhatWg\Url $baseUrl = NULL, &$errors = NULL): ?static {}

    /**
     * Resolve a URL with the current object as the base URL
     * @param string $uri A valid URL string (e.g. `/foo` or `https://example.com/foo`) to apply on
     *     the current object.
     * @param mixed $softErrors An `array` to pass a list of `Uri\WhatWg\UrlValidationError` instances
     *     by reference to provide extended information about the soft errors triggered during reference
     *     resolution.
     * @return static A new `Uri\WhatWg\Url` instance.
     * @link https://www.php.net/manual/en/uri-whatwg-url.resolve.php
     */
    public function resolve(string $uri, &$softErrors = NULL): static {}

    /**
     * Recompose the URL as an ASCII `string`
     * @return string Returns the recomposed URL as an ASCII `string`.
     * @link https://www.php.net/manual/en/uri-whatwg-url.toasciistring.php
     */
    public function toAsciiString(): string {}

    /**
     * Recompose the URL as a Unicode `string`
     * @return string Returns the recomposed URL as a Unicode `string`.
     * @link https://www.php.net/manual/en/uri-whatwg-url.tounicodestring.php
     */
    public function toUnicodeString(): string {}

    /**
     * Modify the fragment component
     * @param ?string $fragment New fragment component.
     * @return static The modified `Uri\WhatWg\Url` instance.
     * @link https://www.php.net/manual/en/uri-whatwg-url.withfragment.php
     */
    public function withFragment(?string $fragment): static {}

    /**
     * Modify the host component
     * @param ?string $host New host component.
     * @return static The modified `Uri\WhatWg\Url` instance.
     * @link https://www.php.net/manual/en/uri-whatwg-url.withhost.php
     */
    public function withHost(?string $host): static {}

    /**
     * Modify the password component
     * @param ?string $password New password component.
     * @return static The modified `Uri\WhatWg\Url` instance.
     * @link https://www.php.net/manual/en/uri-whatwg-url.withpassword.php
     */
    public function withPassword(?string $password): static {}

    /**
     * Modify the path component
     * @param string $path New path component.
     * @return static The modified `Uri\WhatWg\Url` instance.
     * @link https://www.php.net/manual/en/uri-whatwg-url.withpath.php
     */
    public function withPath(string $path): static {}

    /**
     * Modify the port component
     * @param ?int $port New port component.
     * @return static The modified `Uri\WhatWg\Url` instance.
     * @link https://www.php.net/manual/en/uri-whatwg-url.withport.php
     */
    public function withPort(?int $port): static {}

    /**
     * Modify the query component
     * @param ?string $query New query component.
     * @return static The modified `Uri\WhatWg\Url` instance.
     * @link https://www.php.net/manual/en/uri-whatwg-url.withquery.php
     */
    public function withQuery(?string $query): static {}

    /**
     * Modify the scheme component
     * @param string $scheme New scheme component.
     * @return static The modified `Uri\WhatWg\Url` instance.
     * @link https://www.php.net/manual/en/uri-whatwg-url.withscheme.php
     */
    public function withScheme(string $scheme): static {}

    /**
     * Modify the username component
     * @param ?string $username New username component.
     * @return static The modified `Uri\WhatWg\Url` instance.
     * @link https://www.php.net/manual/en/uri-whatwg-url.withusername.php
     */
    public function withUsername(?string $username): static {}
}

/**
 * Describes a URL parsing issue. A recoverable validation error can accompany a
 * successfully parsed URL.
 * @link https://www.php.net/manual/en/class.uri-whatwg-urlvalidationerror.php
 */
class UrlValidationError
{
    /**
     * The input URL at the point where the error was detected.
     * @var string
     */
    public $context;

    /**
     * If `true` the error caused the URL to be rejected as invalid. If `false` the
     * error is a soft error that was automatically corrected during parsing.
     * @var bool
     */
    public $failure;

    /**
     * The type of error.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public $type;

    /**
     * Construct a UrlValidationError object
     * @param string $context The input URL at the point where the error was detected.
     * @param Uri\WhatWg\UrlValidationErrorType $type The type of error.
     * @param bool $failure If `true` the error caused the URL to be rejected as invalid. If `false`
     *     the error is a soft error that was automatically corrected during parsing.
     * @link https://www.php.net/manual/en/uri-whatwg-urlvalidationerror.construct.php
     */
    public function __construct(string $context, Uri\WhatWg\UrlValidationErrorType $type, bool $failure) {}
}

/**
 * The type of error.
 * @link https://www.php.net/manual/en/enum.uri-whatwg-urlvalidationerrortype.php
 */
class UrlValidationErrorType
{
    /**
     * Name of this enum case as written in its declaration. This can differ from the
     * backing value.
     * @var string
     */
    public $name;

    /**
     * WHATWG URL validation issue involving domain invalid code point. Check the
     * reported component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const DomainInvalidCodePoint = UNKNOWN;

    /**
     * WHATWG URL validation issue involving domain to ASCII. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const DomainToAscii = UNKNOWN;

    /**
     * WHATWG URL validation issue involving domain to unicode. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const DomainToUnicode = UNKNOWN;

    /**
     * WHATWG URL validation issue involving file invalid windows drive letter. Check the
     * reported component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const FileInvalidWindowsDriveLetter = UNKNOWN;

    /**
     * WHATWG URL validation issue involving file invalid windows drive letter host.
     * Check the reported component when reviewing the validation errors returned by the
     * parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const FileInvalidWindowsDriveLetterHost = UNKNOWN;

    /**
     * WHATWG URL validation issue involving host invalid code point. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const HostInvalidCodePoint = UNKNOWN;

    /**
     * WHATWG URL validation issue involving host missing. Check the reported component
     * when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const HostMissing = UNKNOWN;

    /**
     * WHATWG URL validation issue involving invalid credentials. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const InvalidCredentials = UNKNOWN;

    /**
     * WHATWG URL validation issue involving invalid reverse soldius. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const InvalidReverseSoldius = UNKNOWN;

    /**
     * WHATWG URL validation issue involving invalid URL unit. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const InvalidUrlUnit = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV4 empty part. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv4EmptyPart = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV4 in IPV6 invalid code point. Check the
     * reported component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv4InIpv6InvalidCodePoint = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV4 in IPV6 out of range part. Check the
     * reported component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv4InIpv6OutOfRangePart = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV4 in IPV6 too few parts. Check the
     * reported component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv4InIpv6TooFewParts = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV4 in IPV6 too many pieces. Check the
     * reported component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv4InIpv6TooManyPieces = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV4 non decimal part. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv4NonDecimalPart = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV4 non numeric part. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv4NonNumericPart = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV4 out of range part. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv4OutOfRangePart = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV4 too many parts. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv4TooManyParts = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV6 invalid code point. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv6InvalidCodePoint = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV6 invalid compression. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv6InvalidCompression = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV6 multiple compression. Check the
     * reported component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv6MultipleCompression = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV6 too few pieces. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv6TooFewPieces = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV6 too many pieces. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv6TooManyPieces = UNKNOWN;

    /**
     * WHATWG URL validation issue involving IPV6 unclosed. Check the reported component
     * when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const Ipv6Unclosed = UNKNOWN;

    /**
     * WHATWG URL validation issue involving missing scheme non relative URL. Check the
     * reported component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const MissingSchemeNonRelativeUrl = UNKNOWN;

    /**
     * WHATWG URL validation issue involving port invalid. Check the reported component
     * when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const PortInvalid = UNKNOWN;

    /**
     * WHATWG URL validation issue involving port out of range. Check the reported
     * component when reviewing the validation errors returned by the parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const PortOutOfRange = UNKNOWN;

    /**
     * WHATWG URL validation issue involving special scheme missing following solidus.
     * Check the reported component when reviewing the validation errors returned by the
     * parser.
     * @var Uri\WhatWg\UrlValidationErrorType
     */
    public const SpecialSchemeMissingFollowingSolidus = UNKNOWN;

    /**
     * Return the enum cases in declaration order.
     */
    public static function cases(): array {}
}
}
