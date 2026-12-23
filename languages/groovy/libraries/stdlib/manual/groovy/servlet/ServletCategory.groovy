import groovy.servlet.ServletCategory;

/** Use `groovy.servlet.ServletCategory` to access these members. */
class ServletCategory {

  /** Reads an HTTP session attribute using property-style access. */
  static Object get(HttpSession session, String key);

  /** Reads a page context attribute using property-style access. */
  static Object get(PageContext context, String key);

  /** Reads a servlet context attribute using property-style access. */
  static Object get(ServletContext context, String key);

  /** Reads a request attribute using property-style access. */
  static Object get(ServletRequest request, String key);

  /** Reads an HTTP session attribute using Groovy subscript syntax. */
  static Object getAt(HttpSession session, String key);

  /** Reads a page context attribute using Groovy subscript syntax. */
  static Object getAt(PageContext context, String key);

  /** Reads a servlet context attribute using Groovy subscript syntax. */
  static Object getAt(ServletContext context, String key);

  /** Reads a request attribute using Groovy subscript syntax. */
  static Object getAt(ServletRequest request, String key);

  /** Stores an HTTP session attribute using Groovy subscript syntax. */
  static void putAt(HttpSession session, String key, Object value);

  /** Stores a page context attribute using Groovy subscript syntax. */
  static void putAt(PageContext context, String key, Object value);

  /** Stores a servlet context attribute using Groovy subscript syntax. */
  static void putAt(ServletContext context, String key, Object value);

  /** Stores a request attribute using Groovy subscript syntax. */
  static void putAt(ServletRequest request, String key, Object value);

  /** Stores an HTTP session attribute using property-style access. */
  static void set(HttpSession session, String key, Object value);

  /** Stores a page context attribute using property-style access. */
  static void set(PageContext context, String key, Object value);

  /** Stores a servlet context attribute using property-style access. */
  static void set(ServletContext context, String key, Object value);

  /** Stores a request attribute using property-style access. */
  static void set(ServletRequest request, String key, Object value);

}
