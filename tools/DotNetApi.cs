// Read paired reference assemblies and XML manuals from a .NET targeting pack.
// Cecil reads metadata without loading the assembly or resolving dependencies.
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Security;
using System.Text.RegularExpressions;
using System.Xml.Linq;
using Mono.Cecil;

/// <summary>Exports C# declarations from reference assemblies and their XML documentation.</summary>
class DotNetApi
{
    static readonly Dictionary<string, string> Keywords = new Dictionary<string, string> {
        ["System.String"] = "string", ["System.Char"] = "char", ["System.Object"] = "object",
        ["System.Int32"] = "int", ["System.Int64"] = "long", ["System.Int16"] = "short",
        ["System.UInt32"] = "uint", ["System.UInt64"] = "ulong", ["System.UInt16"] = "ushort",
        ["System.Boolean"] = "bool", ["System.Double"] = "double", ["System.Single"] = "float",
        ["System.Decimal"] = "decimal", ["System.Void"] = "void", ["System.Byte"] = "byte",
        ["System.SByte"] = "sbyte"
    };
    static readonly Dictionary<string, XElement> Docs = new Dictionary<string, XElement>();
    static readonly HashSet<string> Files = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
    static readonly Regex Spaces = new Regex(@"\s+");
    static int count, documented;

    /// <summary>Removes the metadata arity suffix of a generic type.</summary>
    static string Simple(string name) => name.Split((char)96)[0];
    /// <summary>Spells a nested metadata name with source-level separators.</summary>
    static string Full(TypeReference t) => t.FullName.Replace('/', '.');

    // ECMA XML handles generic parameters, modifiers and array bounds
    // differently from C# source. Match the exact overload before formatting.
    /// <summary>Formats a type for display or for matching an XML member identifier.</summary>
    static string Label(TypeReference t, bool xml = false)
    {
        if (t is GenericParameter param)
            return xml ? (param.Type == GenericParameterType.Method ? "``" : "`") + param.Position : t.Name;
        if (t is GenericInstanceType g)
        {
            var owner = xml ? Regex.Replace(Full(g.ElementType), @"`\d+", "") : Simple(t.Name);
            var args = String.Join(",", g.GenericArguments.Select(a => Label(a, xml)));
            return owner + (xml ? "{" + args + "}" : "<" + args + ">");
        }
        if (t is ArrayType array)
        {
            string dimensions = xml && array.Rank > 1
                ? String.Join(",", Enumerable.Repeat("0:", array.Rank)) : new string(',', array.Rank - 1);
            return Label(array.ElementType, xml) + "[" + dimensions + "]";
        }
        if (t is ByReferenceType reference) return Label(reference.ElementType, xml) + (xml ? "@" : "");
        if (t is PointerType pointer) return Label(pointer.ElementType, xml) + "*";
        if (t is IModifierType modified) return Label(modified.ElementType, xml);
        if (xml) return Full(t);
        return Keywords.TryGetValue(t.FullName, out var keyword) ? keyword : Simple(t.Name);
    }

    /// <summary>Formats one parameter with its type, modifiers and default.</summary>
    static string Parameter(ParameterDefinition p)
    {
        var modifier = p.IsOut ? "out " : p.ParameterType.IsByReference ? (p.IsIn ? "in " : "ref ") :
            p.CustomAttributes.Any(a => a.AttributeType.Name == "ParamArrayAttribute") ? "params " : "";
        string result = modifier + Label(p.ParameterType) + " " + p.Name;
        if (!p.IsOptional) return result;
        object value = p.Constant;
        string literal = value == null ? "default" :
            value is string s ? "\"" + s.Replace("\\", "\\\\").Replace("\"", "\\\"") + "\"" :
            value is bool b ? (b ? "true" : "false") :
            value is char c ? "'\\u" + ((int)c).ToString("x4") + "'" :
            Convert.ToString(value, System.Globalization.CultureInfo.InvariantCulture);
        return result + " = " + literal.Replace("\r", "\\r").Replace("\n", "\\n");
    }

    /// <summary>Extracts readable text from XML documentation elements.</summary>
    static string Prose(XElement element)
    {
        if (element == null) return "";
        var copy = new XElement(element);
        foreach (var item in copy.Descendants().Reverse().ToList())
        {
            string reference = (string)item.Attribute("cref");
            var value = (string)item.Attribute("name") ?? (string)item.Attribute("langword") ??
                (reference == null ? item.Value : Regex.Replace(reference.Substring(2), @"`+\d+", ""));
            item.ReplaceWith(item.Name == "para" ? " " + value + " " : "`" + value + "`");
        }
        return Spaces.Replace(copy.Value, " ").Trim();
    }

    /// <summary>Escapes source text for an XML documentation comment.</summary>
    static string Escape(string text)
    {
        return text.Replace("&", "&amp;").Replace("<", "&lt;").Replace(">", "&gt;");
    }

    /// <summary>Writes the matching documentation or a usage example for this member.</summary>
    static void Comment(string indent, string id, string usage)
    {
        count++;
        Docs.TryGetValue(id, out var doc);
        string intro = Prose(doc?.Element("summary"));
        if (intro.Length > 0) documented++;
        else intro = usage;
        if (indent != "") Console.WriteLine();
        string lead = indent + "/// ";
        Console.WriteLine(lead + "<summary>" + Escape(intro) + "</summary>");
        if (doc == null) return;
        foreach (var field in doc.Elements())
        {
            string kind = field.Name.LocalName;
            if (kind != "param" && kind != "returns" && kind != "exception") continue;
            string value = Prose(field);
            if (value.Length == 0) continue;
            string attr = kind == "param" ? "name" : "cref";
            string key = (string)field.Attribute(attr);
            string attribute = key == null ? "" : " " + attr + "=\"" + SecurityElement.Escape(key) + "\"";
            Console.WriteLine(lead + "<" + kind + attribute + ">" + Escape(value) + "</" + kind + ">");
        }
    }

    /// <summary>Formats a generic parameter list for a declaration.</summary>
    static string Arguments(IEnumerable<GenericParameter> parameters)
    {
        string names = String.Join(",", parameters.Select(p => p.Name));
        return names == "" ? "" : "<" + names + ">";
    }

    /// <summary>Emits a type and its public declarations at the requested indentation.</summary>
    static void WriteType(TypeDefinition t, string indent)
    {
        string full = Full(t);
        string name = Simple(t.Name);
        string kind = t.IsEnum ? "enum" : t.IsInterface ? "interface" : t.IsValueType ? "struct" : "class";
        string baseType = kind == "class" && t.BaseType != null && t.BaseType.FullName != "System.Object"
            ? " : " + Label(t.BaseType) : "";
        Comment(indent, "T:" + full, "Use `" + name + "` from `" + full + "`.");
        Console.WriteLine(indent + "public " + kind + " " + name + Arguments(t.GenericParameters) + baseType + " {");
        string next = indent + "  ";
        foreach (var f in t.Fields.Where(f => f.IsPublic && !f.IsSpecialName))
        {
            string member = name + "." + f.Name;
            Comment(next, "F:" + full + "." + f.Name, "Read `" + member + "` as a `" + Label(f.FieldType) + "` value.");
            if (t.IsEnum) Console.WriteLine(next + f.Name + ",");
            else Console.WriteLine(next + "public " + (f.IsLiteral ? "const " : f.IsStatic ? "static " : "") +
                Label(f.FieldType) + " " + f.Name + ";");
        }
        foreach (var p in t.Properties)
        {
            var access = p.GetMethod?.IsPublic == true ? p.GetMethod : p.SetMethod;
            if (access?.IsPublic != true) continue;
            string args = p.HasParameters ? "(" + String.Join(",", p.Parameters.Select(v => Label(v.ParameterType, true))) + ")" : "";
            Comment(next, "P:" + full + "." + p.Name + args, "Access the `" + Label(p.PropertyType) + "` property `" + name + "." + p.Name + "`.");
            string body = (p.GetMethod?.IsPublic == true ? "get; " : "") + (p.SetMethod?.IsPublic == true ? "set; " : "");
            Console.WriteLine(next + "public " + (access.IsStatic ? "static " : "") + Label(p.PropertyType) + " " + p.Name + " { " + body + "}");
        }
        foreach (var e in t.Events.Where(e => e.AddMethod?.IsPublic == true))
        {
            Comment(next, "E:" + full + "." + e.Name, "Use `+=` to subscribe to `" + e.Name + "` and `-=` to remove the same handler.");
            Console.WriteLine(next + "public " + (e.AddMethod.IsStatic ? "static " : "") + "event " + Label(e.EventType) + " " + e.Name + ";");
        }
        // C# extension properties live under synthetic grouping types. Use
        // the public implementation for its type and XML ID, then present
        // the source property once on the extended type.
        var extensions = new HashSet<string>(t.NestedTypes
            .Where(n => n.Name.StartsWith("<G>$"))
            .SelectMany(n => n.Properties).Select(p => "get_" + p.Name));
        foreach (var m in t.Methods.Where(m => m.IsPublic && (!m.IsSpecialName || m.IsConstructor)))
        {
            var method = m.IsConstructor ? name : m.Name;
            var id = "M:" + full + "." + (m.IsConstructor ? "#ctor" : m.Name);
            if (m.HasGenericParameters) id += "``" + m.GenericParameters.Count;
            if (m.HasParameters) id += "(" + String.Join(",", m.Parameters.Select(p => Label(p.ParameterType, true))) + ")";
            if (extensions.Contains(method))
            {
                string field = method.Substring(4);
                Comment(next, id, "Read the " + field + " value for each element of a `" + name +
                    "<T>` vector. The element type must support this numeric constant.");
                Console.WriteLine(next + "public static " + Label(m.ReturnType) + " " + field + " { get; }");
                continue;
            }
            var call = (m.IsConstructor ? "new " : m.IsStatic ? name + "." : "") +
                method + "(" + String.Join(", ", m.Parameters.Select(p => p.Name)) + ")";
            Comment(next, id, "Call `" + call + "`" + (m.IsConstructor || m.ReturnType.FullName == "System.Void"
                ? "." : " to obtain a `" + Label(m.ReturnType) + "` value."));
            var prefix = m.IsConstructor ? "" : (m.IsStatic ? "static " : "") + Label(m.ReturnType) + " ";
            Console.WriteLine(next + "public " + prefix + method + Arguments(m.GenericParameters) +
                "(" + String.Join(", ", m.Parameters.Select(Parameter)) + ");");
        }
        foreach (var nested in t.NestedTypes.Where(n => n.IsNestedPublic && !n.Name.StartsWith("<")))
            WriteType(nested, next);
        Console.WriteLine(indent + "}");
    }

    /// <summary>Pairs the reference assemblies with their manuals and writes the stubs.</summary>
    static void Main(string[] args)
    {
        foreach (string dll in Directory.GetFiles(args[0], "*.dll").OrderBy(x => x, StringComparer.Ordinal))
        {
            var xml = Path.ChangeExtension(dll, ".xml");
            Docs.Clear();
            if (File.Exists(xml))
            {
                foreach (var item in XDocument.Load(xml).Descendants("member"))
                    Docs[(string)item.Attribute("name")] = item;
            }
            using (var assembly = AssemblyDefinition.ReadAssembly(dll))
            {
                foreach (var t in assembly.MainModule.Types.Where(t => t.IsPublic))
                {
                    string filename = t.Namespace.Replace('.', '/') + "/" + t.Name.Replace('`', '-') + ".cs";
                    if (!Files.Add(filename)) throw new InvalidDataException("Duplicate type " + filename);
                    Console.WriteLine("\f" + filename);
                    if (!Keywords.ContainsKey(t.FullName)) Console.WriteLine("using " + t.Namespace + ";\n");
                    WriteType(t, "");
                }
            }
        }
        Console.WriteLine("\fAliases.cs");
        foreach (var entry in Keywords.OrderBy(x => x.Key, StringComparer.Ordinal))
        {
            if (entry.Value == "void") continue;
            Console.WriteLine("/// <summary>The C# keyword `" + entry.Value +
                "` refers to `" + entry.Key + "`. Both spellings share the same members.</summary>");
            Console.WriteLine("using @" + entry.Value + " = " + entry.Key + ";");
        }
        Console.Error.WriteLine("C# XML summaries: {0} of {1} declarations", documented, count);
    }
}
