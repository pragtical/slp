// Read declaration trees without compiling, loading or running the JDK sources.
// Run through tools/update_api.lua with a matching JDK and source archive.
import com.sun.source.doctree.*;
import com.sun.source.tree.*;
import com.sun.source.util.*;
import java.net.URI;
import java.nio.file.Path;
import java.util.*;
import java.util.stream.Collectors;
import java.util.zip.ZipFile;
import java.util.zip.ZipEntry;
import javax.lang.model.element.Modifier;
import javax.tools.*;

/** Exports public JDK declarations and their Javadoc as tab-separated records. */
class JavaApi {
  /** Converts inline Javadoc tags and markup into readable summaries. */
  static String clean(String value) {
    return value.replaceAll("(?i)<sup>(.*?)</sup>", "^($1)")
        .replaceAll("(?i)<sub>(.*?)</sub>", "_($1)")
        .replaceAll("\\{@link(?:plain)?\\s+[^{}\\s()]+(?:\\([^()]*\\))?\\s+([^{}]+)\\}", "`$1`")
        .replaceAll("\\{@(?:code|literal|link(?:plain)?)\\s+([^{}]+)\\}", "`$1`")
        .replaceAll("<(?:code|tt)>(.*?)</(?:code|tt)>", "`$1`")
        .replaceAll("</?(?:i|b|em|strong|p|sup|sub|ul|ol|li|pre|a)(?: [^>]*)?>", "")
        .replaceAll("\\{@return (.+)\\}", "Returns $1.")
        .replaceAll("\\{@(index|jls|jvms) ([^{}]+)\\}", "$2")
        .replaceAll("</?cite>", "")
        .replace("&middot;", "·").replace("&times;", "×").replace("&nbsp;", " ")
        .replace("&minus;", "−").replace("&le;", "≤").replace("&ge;", "≥")
        .replace("&lt;", "<").replace("&gt;", ">").replace("&amp;", "&")
        .replaceAll("\\s+", " ").replace("*/", "* /").trim();
  }

  /** Joins and normalizes a sequence of documentation nodes. */
  static String text(List<? extends DocTree> nodes) {
    return clean(nodes.stream().map(Object::toString).collect(Collectors.joining()));
  }

  /** Collects the description and supported block tags of one declaration. */
  static String docs(DocCommentTree doc) {
    if (doc == null) return "";
    String intro = text(doc.getFirstSentence());
    if (intro.isEmpty() || intro.contains("{@inheritDoc}") || intro.length() > 520) return "";
    var lines = new ArrayList<String>();
    lines.add(intro);
    for (var item : doc.getBlockTags()) {
      String detail = switch (item) {
        case ParamTree p when !p.isTypeParameter() ->
            "@param " + p.getName() + " " + text(p.getDescription());
        case com.sun.source.doctree.ReturnTree r -> "@return " + text(r.getDescription());
        case ThrowsTree t -> "@throws " + t.getExceptionName() + " " + text(t.getDescription());
        default -> "";
      };
      if (!detail.isEmpty() && !detail.contains("{@inheritDoc}") && detail.length() < 260)
        lines.add(detail);
    }
    return String.join("\u001e", lines);
  }

  /** Formats a type without source annotations or long package prefixes. */
  static String type(Tree tree) {
    return clean(tree.toString().replaceAll("@[\\w.]+(?:\\([^()]*\\))?\\s*", "")
        .replaceAll("\\b(?:[a-z]\\w*\\.)+([A-Z])", "$1"));
  }

  /** Writes one record in the field order consumed by the Lua generator. */
  static void print(String... fields) {
    System.out.println(String.join("\t", fields));
  }

  /** Reads exported packages from the selected JDK source archive. */
  public static void main(String[] args) throws Exception {
    var source = System.getenv("JDK_SOURCES");
    Path archive = source == null ? Path.of(System.getProperty("java.home"), "lib", "src.zip")
                                  : Path.of(source);
    var files = new ArrayList<JavaFileObject>();
    try (var zip = new ZipFile(archive.toFile())) {
      var exported = new HashSet<String>();
      for (var pkg : Object.class.getModule().getDescriptor().exports()) {
        if (!pkg.isQualified()) exported.add(pkg.source().replace('.', '/'));
      }
      for (String path : zip.stream().map(ZipEntry::getName).sorted().toList()) {
        if (!path.startsWith("java.base/") || !path.endsWith(".java")) continue;
        if (path.lastIndexOf('/') < 10 || !exported.contains(path.substring(10, path.lastIndexOf('/')))) continue;
        var content = new String(zip.getInputStream(zip.getEntry(path)).readAllBytes(),
            java.nio.charset.StandardCharsets.UTF_8);
        files.add(new SimpleJavaFileObject(URI.create("memory:///" + path), JavaFileObject.Kind.SOURCE) {
          public CharSequence getCharContent(boolean ignore) { return content; }
        });
      }
    }
    var javac = ToolProvider.getSystemJavaCompiler();
    var task = (JavacTask) javac.getTask(null, null, null, List.of("-proc:none"), null, files);
    var docs = DocTrees.instance(task);
    for (var file : task.parse()) {
      for (var decl : file.getTypeDecls()) {
        if (!(decl instanceof ClassTree cls) || !file.getSourceFile().getName().endsWith("/" + cls.getSimpleName() + ".java")) continue;
        if (!cls.getModifiers().getFlags().contains(Modifier.PUBLIC)
            && !cls.getSimpleName().contentEquals("AbstractStringBuilder")) continue;
        var base = new ArrayList<String>();
        if (cls.getExtendsClause() != null) base.add(type(cls.getExtendsClause()));
        for (var part : cls.getImplementsClause()) base.add(type(part));
        var root = TreePath.getPath(file, decl);
        boolean iface = cls.getKind() == Tree.Kind.INTERFACE
            || cls.getKind() == Tree.Kind.ANNOTATION_TYPE;
        boolean enumeration = cls.getKind() == Tree.Kind.ENUM;
        String owner = cls.getSimpleName().toString();
        print(iface ? "interface" : "class", file.getPackageName().toString(),
            cls.getSimpleName().toString(), String.join(", ", base), docs(docs.getDocCommentTree(root)));
        // The compiler supplies both methods for each enum (JLS 8.9.3).
        if (enumeration) {
          print("static", owner + "[]", "values", "()",
              "Return the " + owner + " constants in declaration order. Iterate over the array with a for-each loop.");
          print("static", owner, "valueOf", "(String name)",
              "Look up a " + owner + " constant by its exact, case-sensitive name."
              + "\u001e@param name The declared name without surrounding whitespace."
              + "\u001e@throws IllegalArgumentException No constant has that name.");
        }
        boolean concrete = !iface && !enumeration && !cls.getModifiers().getFlags().contains(Modifier.ABSTRACT);
        boolean declaredConstructor = false;
        for (var item : cls.getMembers()) {
          if (item instanceof VariableTree field) {
            var flags = field.getModifiers().getFlags();
            if (!iface && !flags.contains(Modifier.PUBLIC)) continue;
            boolean shared = iface || flags.contains(Modifier.STATIC);
            String description = docs(docs.getDocCommentTree(new TreePath(root, field)));
            String fieldName = field.getName().toString();
            if (description.isEmpty() && enumeration && field.getType().toString().equals(owner)) {
              description = "The `" + owner + "." + fieldName + "` enum constant. Use `case "
                  + fieldName + "` when switching on a `" + owner + "` value.";
            }
            if (owner.equals("Attributes") && fieldName.startsWith("NAME_")
                && description.matches("\\w+")) {
              description = "The class file attribute name `" + description
                  + "`. Compare it with an attribute's name when inspecting class files.";
            }
            boolean constant = shared && (iface || flags.contains(Modifier.FINAL));
            print(constant ? "constant" : shared ? "static-field" : "field",
                type(field.getType()), fieldName, "", description);
            continue;
          }
          if (!(item instanceof MethodTree method)) continue;
          boolean constructor = method.getReturnType() == null;
          if (constructor) {
            declaredConstructor = true;
            if (!concrete) continue;
          }
          var flags = method.getModifiers().getFlags();
          if (flags.contains(Modifier.PRIVATE) || !iface && !flags.contains(Modifier.PUBLIC)) continue;
          var params = new ArrayList<String>();
          for (var p : method.getParameters()) {
            var t = type(p.getType());
            if (p.toString().contains("...")) t = t.replaceFirst("\\[\\]$", "...");
            params.add(t + " " + p.getName());
          }
          String description = docs(docs.getDocCommentTree(new TreePath(root, item)));
          String signature = "(" + String.join(", ", params) + ")";
          if (constructor) {
            if (description.isEmpty()) {
              String arguments = method.getParameters().stream().map(p -> p.getName().toString())
                  .collect(Collectors.joining(", "));
              description = "Create an instance with `new " + owner + "(" + arguments + ")`.";
            }
            print("constructor", owner, owner, signature, description);
          } else {
            print(flags.contains(Modifier.STATIC) ? "static" : "method", type(method.getReturnType()),
                method.getName().toString(), signature, description);
          }
        }
        if (concrete && !declaredConstructor && cls.getKind() == Tree.Kind.CLASS) {
          print("constructor", owner, owner, "()", "Use the implicit public no-argument constructor to create a " + owner + ".");
        }
      }
    }
  }
}
