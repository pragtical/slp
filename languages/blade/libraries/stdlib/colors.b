import colors

/**
 * ANSI font styles available for console applications.
 *
 * @type dictionary
 */
var style

/**
 * Standard ANSI text colors available for console applications.
 *
 * @type dictionary
 */
var text_color

/**
 * Standard ANSI background colors available for console applications.
 *
 * @type dictionary
 */
var background

/**
 * Returns a terminal printable text with the given color (or style) and background if given.
 *
 * @note The color argument can be replace with a style.
 * @param string value
 * @param int? color
 * @param int? bg
 * @returns string
 */
def text(value, color, bg) {}

/**
 * Converts RGB color to ASI-256 color number.
 *
 * @param int r
 * @param int g
 * @param int b
 * @returns number
 */
def rgb_to_ansi256(r, g, b) {}

/**
 * Converts ANSI-256 color number to ANSI-16 color number.
 *
 * @param int code
 * @returns number
 */
def ansi256_to_ansi(code) {}

/**
 * Converts the hexadecimal string _h_ to its RGBA component
 *
 * @param string h
 * @returns list
 */
def hex_to_rgb(h) {}

/**
 * Converts the given hexadecimal color to its ANSI-256 number.
 *
 * @param string color
 * @returns number
 */
def hex_to_ansi256(color) {}

/**
 * Converts the given hexadecimal color to its ANSI-16 number.
 *
 * @note For use with `text()`, this should be preferred over `hex_to_ansi256`
 * @param string color
 * @returns number
 */
def hex_to_ansi(color) {}

/**
 * Converts the given hexadecimal color to its terminal compatible color.
 *
 * @note For use with `text()`, this should be preferred over `hex_to_ansi256` and `hex_to_ansi`
 * @note _color_ can include the '#' character. E.g. `#ff0`.
 * @param string color
 * @returns number
 */
def hex(color) {}

/**
 * Converts the given RGB color to its terminal compatible color.
 *
 * @param number r
 * @param number g
 * @param number b
 * @returns number
 */
def rgb(r, g, b) {}

/**
 * Converts the given HSL color to its terminal compatible color.
 *
 * @param number h
 * @param number s
 * @param number l
 * @returns number
 */
def hsl(h, s, l) {}

/**
 * Converts the given HSV color to its terminal compatible color.
 *
 * @param number h
 * @param number s
 * @param number v
 * @returns number
 */
def hsv(h, s, v) {}

/**
 * Converts the given HWB color to its terminal compatible color.
 *
 * @param number h
 * @param number w
 * @param number b
 * @returns number
 */
def hwb(h, w, b) {}

/**
 * Converts the given CMYK color to its terminal compatible color.
 *
 * @param number c
 * @param number m
 * @param number y
 * @param number k
 * @returns number
 */
def cmyk(c, m, y, k) {}

/**
 * Converts the given XYZ color to its terminal compatible color.
 *
 * @param number x
 * @param number y
 * @param number z
 * @returns number
 */
def xyz(x, y, z) {}

/**
 * Converts a RGB components into its corresponding hexadecimal color.
 *
 * @param int r
 * @param int g
 * @param int b
 * @param int? a
 * @returns string
 */
def rgb_to_hex(r, g, b, a) {}

/**
 * Converts a RGB color into its corresponding HSL components.
 *
 * @param int r
 * @param int g
 * @param int b
 * @returns list[float]
 */
def rgb_to_hsl(r, g, b) {}

/**
 * Converts a RGB color into its corresponding HSV components.
 *
 * @param int r
 * @param int g
 * @param int b
 * @returns list[float]
 */
def rgb_to_hsv(r, g, b) {}

/**
 * Converts a RGB color into its corresponding HWB components.
 *
 * @param int r
 * @param int g
 * @param int b
 * @returns list[float]
 */
def rgb_to_hwb(r, g, b) {}

/**
 * Converts a RGB color into its corresponding CMYK components.
 *
 * @param int r
 * @param int g
 * @param int b
 * @returns list[float]
 */
def rgb_to_cmyk(r, g, b) {}

/**
 * Converts a RGB color into its corresponding XYZ color space components.
 *
 * @param int r
 * @param int g
 * @param int b
 * @returns list[float]
 */
def rgb_to_xyz(r, g, b) {}

/**
 * Converts a RGB color into its corresponding LAB color components.
 *
 * @param int r
 * @param int g
 * @param int b
 * @returns list[float]
 */
def rgb_to_lab(r, g, b) {}

/**
 * Converts a HSL color into its corresponding RGB color components.
 *
 * @param number h
 * @param number s
 * @param number l
 * @returns list[float]
 */
def hsl_to_rgb(h, s, l) {}

/**
 * Converts a HSL color into its corresponding HSV color components.
 *
 * @param number h
 * @param number s
 * @param number l
 * @returns list[float]
 */
def hsl_to_hsv(h, s, l) {}

/**
 * Converts a HSV color into its corresponding RGB color components.
 *
 * @param number h
 * @param number s
 * @param number v
 * @returns list[float]
 */
def hsv_to_rgb(h, s, v) {}

/**
 * Converts a HSV color into its corresponding HSL color components.
 *
 * @param number h
 * @param number s
 * @param number v
 * @returns list[float]
 */
def hsv_to_hsl(h, s, v) {}

/**
 * Converts a HWB color into its corresponding RGB color components.
 *
 * @param number h
 * @param number w
 * @param number b
 * @returns list[float]
 */
def hwb_to_rgb(h, w, b) {}

/**
 * Converts a CMYK color into its corresponding RGB color components.
 *
 * @param number c
 * @param number m
 * @param number y
 * @param number k
 * @returns list[float]
 */
def cmyk_to_rgb(c, m, y, k) {}

/**
 * Converts a XYZ color into its corresponding RGB color components.
 *
 * @param number x
 * @param number y
 * @param number z
 * @returns list[float]
 */
def xyz_to_rgb(x, y, z) {}
