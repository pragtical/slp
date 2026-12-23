import html.entities

/**
 * Dictionary of HTML entity name to the Unicode code point
 * @type dict
 */
var name2codepoint

/**
 * Dictionary of HTML5 named character references to the equivalent Unicode character(s).
 * @type dict
 */
var html5

/**
 * Dictionary of Unicode code point to the HTML entity name
 * @type dict
 */
var codepoint2name

/**
 * Dictionary of HTML entity name to the character
 * (or a character reference if the character is outside the Latin-1 range)
 */
var entitydefs
