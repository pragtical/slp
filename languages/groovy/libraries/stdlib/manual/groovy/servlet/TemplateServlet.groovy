import groovy.servlet.TemplateServlet;

/** Use `groovy.servlet.TemplateServlet` to access these members. */
class TemplateServlet {

  /** Initializes the servlet from hints the container passes. */
  void init(ServletConfig config);

  /** Services the request with a response. */
  void service(HttpServletRequest request, HttpServletResponse response);

}
