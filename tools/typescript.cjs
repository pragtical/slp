// Read declarations only. Do not load a project's tsconfig or evaluate sources.
const fs = require("node:fs");
const path = require("node:path");
const ts = require(process.argv[2]);
const dir = path.join(process.argv[2], "lib");
const globals = new Map();
const aliases = {
  Console: "console",
  Document: "document",
  Location: "location",
  Window: "window",
  Navigator: "navigator",
  String: "string",
  Number: "number",
  Boolean: "boolean",
};
/**
 * Read the first JSDoc block with descriptive text.
 * @param {import("typescript").Node} node
 */
function documentation(node) {
  const doc = node.jsDoc?.find((block) => block.comment);
  if (!doc) return undefined;
  const summary = ts.getTextOfJSDocComment(doc.comment);
  if (!summary) return undefined;
  return summary.split(/\n\s*\n/)[0].replace(/\s+/g, " ").trim();
}

/**
 * Collapse line breaks in a signature fragment.
 * @param {import("typescript").Node} [node]
 */
const compact = (node) => node?.getText().replace(/\s+/g, " ");
const builtinDocs = {
  postMessage: "Send a structured message to a window. Specify the expected target origin when transmitting data across origins.",
  scroll: "Move the document viewport to the given horizontal and vertical offsets in CSS pixels.",
  scrollBy: "Shift the viewport relative to its current position. Positive offsets move right and down.",
  scrollTo: "Move to absolute document coordinates. Pass an options object to request smooth scrolling.",
  toString: "Return the window's string representation. Use location.href for the current URL.",
  cancelAnimationFrame: "Cancel a pending frame callback using the handle returned by requestAnimationFrame.",
  requestAnimationFrame: "Run a callback before the next repaint. The timestamp is in milliseconds. Request another frame inside the callback to animate continuously.",
  atob: "Decode Base64 to a binary string. Each code unit represents one byte. Invalid input throws an exception.",
  btoa: "Encode a binary string as Base64. Convert Unicode text to bytes first because each input character must fit in a byte.",
  createImageBitmap: "Asynchronously decode an image source into a bitmap. Call close() on the bitmap when its resources are no longer needed.",
  queueMicrotask: "Run the callback after the current script finishes and before the next task. Avoid recursive scheduling that can delay rendering.",
  reportError: "Report a caught error through the host's uncaught exception reporting mechanism.",
  structuredClone: "Deep-copy supported values, including cyclic graphs. Objects listed for transfer are detached from the original.",
  fetch: "Request a resource asynchronously. After awaiting the response, check `response.ok` before reading the body. HTTP error responses still fulfill the promise.",
  parseInt: "Parse the initial digits using the supplied radix. Pass `10` for decimal input and check for `NaN` if no digits match.",
  parseFloat: "Read a decimal prefix, ignoring leading whitespace. Check for `NaN` before using the result.",
  setTimeout: "Schedule one call after a delay in milliseconds. Save the returned identifier for `clearTimeout`.",
  setInterval: "Schedule repeated callbacks at a delay in milliseconds. Cancel the timer with `clearInterval` when the work ends.",
  clearInterval: "Stop future calls for the interval identifier returned by `setInterval`.",
  clearTimeout: "Cancel a pending one-shot timer using the identifier returned by `setTimeout`.",
  encodeURIComponent: "Percent-encode a single URL component. Use this for a query value, preserving separators outside the component.",
  decodeURIComponent: "Decode a percent-encoded URL component. Malformed escape sequences throw `URIError`.",
};
// Read a local MDN content checkout when refreshing browser APIs. Only
// follow reference links from the SDK, never URLs from an editor project.
const mdn = process.env.MDN_CONTENT;
const pages = new Map();
/**
 * Normalize reference Markdown for use inside a stub comment.
 * @param {string} text
 */
function cleanMarkdown(text) {
  return text
    .replace(/\{\{(?:domxref|jsxref|cssxref|glossary|htmlElement)\("([^"]+)"(?:,\s*"([^"]+)")?\)\}\}/gi,
      (_, name, label) => "`" + (label || name) + "`")
    .replace(/\[([^\]]+)\]\(\/en-US\/docs\/[^)]+\)/g, "$1")
    .replace(/\*\*(`[^`]+`)\*\*/g, "$1")
    .replace(/\s+/g, " ").trim();
}
/**
 * Resolve an SDK documentation link against the local reference checkout.
 * @param {?string} link
 */
function intro(link) {
  if (!mdn || !link) return;
  const slug = link.match(/developer\.mozilla\.org\/(?:en-US\/)?docs\/(Web\/API\/[\w/-]+)/i)?.[1];
  if (!slug) return;
  if (pages.has(slug)) return pages.get(slug);
  const filename = path.join(mdn, "files/en-us", slug.toLowerCase(), "index.md");
  if (fs.existsSync(filename)) {
    const page = fs.readFileSync(filename, "utf8").replace(/\r/g, "");
    const body = page.replace(/^---\n[^]*?\n---\n/, "").trim();
    for (const part of body.split(/\n\s*\n/)) {
      if (/^(?:\{\{[^\n]+\}\}|>.*|<!--.*-->)$/s.test(part)) continue;
      if (/^[#<|!]/.test(part)) break;
      let help = cleanMarkdown(part);
      if (help.length > 540) help = help.match(/^(.{1,500}?[.?!]) /)?.[1] || "";
      if (help && !/\{\{|\}\}|\*\/|!\[|<\w|\x60\x60\x60/.test(help)) pages.set(slug, help);
      break;
    }
  }
  return pages.get(slug);
}

/**
 * Match the name and value of each WebGL constant against the MDN reference.
 * Keep the parameter queries as usage examples.
 */
function webglConstants() {
  const docs = new Map();
  if (!mdn) return docs;
  const source = path.join(mdn, "files/en-us/web/api/webgl_api/constants/index.md");
  let section;
  for (const line of fs.readFileSync(source, "utf8").split("\n")) {
    if (line.startsWith("### ")) section = line.slice(4).trim();
    const row = line.match(/^\|\s*`(\w+)`\s*\|\s*(0x[\da-f]+)\s*\|\s*(.*?)\s*\|$/i);
    if (!row) continue;
    const [, key, value, details] = row;
    let help = cleanMarkdown(details);
    if (section === "Getting GL parameter information") {
      help = ("Query with `gl.getParameter(gl." + key + ")`. " + help).trim();
    }
    if (help && !help.includes("{{")) docs.set(key + ":" + Number(value), help);
  }
  return docs;
}
const webgl = webglConstants();
/**
 * Keep the original description and supplement it with a reference link.
 * @param {?string} help
 * @param {?string} link
 * @param {string} api
 */
function withReference(help, link, api) {
  if (!help && !link && mdn) {
    const url = "https://developer.mozilla.org/en-US/docs/Web/API/" + api;
    help = intro(url);
    if (help) link = "[MDN Reference](" + url + ")";
  }
  const text = help || intro(link);
  return text && link ? text + "\n\n" + link : text || link;
}
/**
 * Look up member help using the original SDK spelling of its owner.
 * @param {import("typescript").Node} member
 * @param {string} owner
 * @param {string} name
 */
function memberDocs(member, owner, name) {
  const summary = documentation(member);
  if (summary && !summary.startsWith("[MDN Reference]")) return summary;
  const args = member.parameters;
  const eventType = args?.[0]?.type?.getText();
  let doc = "";
  if (name === "addEventListener" && args?.[0]?.name.getText() === "type") {
    doc = eventType === "string"
      ? "Register a handler for a named event, including custom events. Set `once: true` to unregister it after its first call."
      : "Choose an event name from the target's event map. The listener receives that event's specific type. Keep its function reference for removal.";
  } else if (name === "removeEventListener" && args?.[0]?.name.getText() === "type") {
    doc = eventType === "string"
      ? "Detach the listener registered for this event name. The function reference and capture flag must match the original registration."
      : "Remove a typed listener for the selected event. Supply the original callback and the same capture setting.";
  } else if (name.startsWith("on") && member.type?.getText().includes("=>")) {
    doc = "Assign a callback for the `" + name.slice(2) + "` event. Assign `null` to clear this handler or use `addEventListener` for independent listeners.";
  } else if (owner.endsWith("EventMap") && ts.isPropertySignature(member)) {
    doc = "The `" + name + "` event supplies a `" + compact(member.type) + "` to a listener registered for this name.";
  } else if (name === "getExtension" && owner.startsWith("WebGL")) {
    doc = "Enable a WebGL extension for this context. Check for `null` before using the extension, as availability depends on the implementation.";
  } else if (name === "createEvent" && owner === "Document") {
    doc = "Create an uninitialized event of the requested interface. Initialize it before dispatch. Prefer an event constructor in new code.";
  } else if (name === "prototype" && owner.endsWith("Constructor")) {
    doc = "Prototype providing shared instance members of `" + owner.slice(0, -11) + "`. Changes can affect existing instances.";
  } else if (name === "forEach" && args?.[0]?.name.getText().startsWith("callback")) {
    doc = "Call the supplied function for each entry in iteration order. The callback's return value is ignored.";
  }
  if (!doc && ts.isPropertySignature(member) && /^(WebGL|WEBGL_|ANGLE_|EXT_|OES_)/.test(owner)) {
    doc = webgl.get(name + ":" + Number(compact(member.type)));
  }
  return withReference(doc, summary, owner + "/" + name);
}

const functions = [];
const variables = new Map();
const objects = new Set();
const types = [];
const namespaces = new Map();
const constructors = [];
const nested = new Map();
/**
 * Map an interface name to its runtime spelling.
 * @param {string} name
 */
const aliasOf = (name) => Object.hasOwn(aliases, name) ? aliases[name] : name;
/**
 * Test whether a property name can be used with dot access.
 * @param {import("typescript").Node} node
 */
const identifier = (node) => node && (ts.isIdentifier(node) ||
  ts.isStringLiteral(node) && /^[A-Za-z_$][\w$]*$/.test(node.text));

/**
 * Append a declaration to its owner and keep distinct constructor overloads.
 * @param {object} owner
 * @param {import("typescript").Node} member
 * @param {string} base
 * @param {boolean} [shared]
 */
function addMember(owner, member, base, shared) {
  if (ts.isConstructSignatureDeclaration(member) && owner.kind === "class") {
    const signature = "(" + member.parameters.map(compact).join(", ") + ")";
    if (owner.members.some((m) => m.kind === "constructor" && m.signature === signature)) return;
    const example = member.parameters.map((p) => p.name.getText()).join(", ");
    const help = documentation(member) ?? owner.description;
    const usage = "Construct an instance with `new " + owner.name + "(" + example + ")`.";
    const lines = [usage + (help ? "\n\n" + help : "")];
    for (const param of member.parameters) {
      const doc = ts.getJSDocParameterTags(param).find((tag) => tag.comment);
      const detail = doc && ts.getTextOfJSDocComment(doc.comment);
      if (detail) lines.push("@param " + param.name.getText() + " " + detail.replace(/\s+/g, " ").trim());
    }
    const description = lines.join("\n");
    owner.members.push({ name: "constructor", kind: "constructor", signature, description });
    return;
  }
  if (!identifier(member.name)) return;
  const name = member.name.text;
  const result = compact(member.type);
  if (!result) return;
  let description = memberDocs(member, base, name);
  if (!description || description.startsWith("[MDN Reference]")) {
    const resultName = result.replace(/^0x.+$/, "number");
    let usage;
    if (base.endsWith("TagNameMap")) {
      usage = "The `" + name + "` tag maps to `" + result + "`. Use `querySelector(\"" + name + "\")` and handle a missing element.";
    } else if (shared && base.startsWith("WebGL") && name !== "prototype") {
      usage = "WebGL token `" + result + "`. Use the named constant `gl." + name + "` on a compatible rendering context.";
    } else if (base === "IteratorObject" && name === "reduce") {
      usage = "Fold values from left to right. Providing an initial value also defines the result for an empty iterator.";
    } else if (base === "IteratorObject" && name === "find") {
      usage = "Consume values until the predicate succeeds. Return the matching value or undefined if the iterator is exhausted.";
    } else if (base === "RegExpConstructor") {
      usage = "Legacy state from the most recent regular expression match. Read the array returned by `exec()` instead, before another match changes this value.";
    } else if (base === "CSS") {
      usage = name === "supports" ? "Test a CSS condition such as `CSS.supports('display: grid')` before enabling a feature."
        : "Create a typed CSS length in `" + name + "` units. For example, `CSS." + name + "(2)` returns a CSSUnitValue.";
    } else if (base === "Reflect") {
      usage = {apply:"Call the target with the supplied receiver and argument list.", construct:"Create an instance with the supplied argument list. The optional new target controls the prototype.", set:"Assign a property on the receiver. Check the Boolean result to detect a failed write."}[name];
    } else if (base === "DigitalCredential") {
      usage = "Check whether this browser permits the named digital credential protocol before requesting credentials.";
    } else if (base.startsWith("Intl.")) {
      const type = base.slice(5);
      const option = type.endsWith("Options");
      usage = option ? "Pass `" + name + "` in the options for `Intl." + type.slice(0, -7) + "`. Accepted type: `" + resultName + "`."
        : "Access `" + name + "` on an `" + base + "` value. " + (member.parameters ? "The call returns" : "Its type is") + " `" + resultName + "`.";
    } else if (base.startsWith("WebAssembly")) {
      usage = "Use `" + base + "." + name + "` with the WebAssembly API. " + (member.parameters ? "The call returns" : "Its type is") + " `" + resultName + "`.";
    }
    if (usage) description = usage + (description ? "\n\n" + description : "");
  }
  if (!description && shared && name === "prototype") {
    description = "Prototype shared by instances of `" + base + "`. Use it to inspect the instance API.";
  }
  if (ts.isPropertySignature(member) || ts.isGetAccessorDeclaration(member)) {
    // A class field named constructor must use a computed property name.
    const kind = name === "constructor" ? "field" : "property";
    owner.members.push({ name, description, static: shared, kind, typeref: result });
  } else if (ts.isMethodSignature(member) || ts.isFunctionDeclaration(member)) {
    const signature = "(" + member.parameters.map(compact).join(", ") + ")";
    const kind = ts.isFunctionDeclaration(member) ? "function" : "method";
    owner.members.push({ name, description, static: shared, kind, signature, typeref: result });
  }
}

/**
 * Record a public type alias and retain its generic parameters.
 * @param {import("typescript").TypeAliasDeclaration} node
 * @param {string} filename
 */
function readAlias(node, filename) {
  const name = node.name.text;
  if (name.startsWith("_")) return;
  const params = node.typeParameters?.map(compact).join(", ");
  const result = node.type.getText().replace(/\/\/[^\n]*/g, "").replace(/\s+/g, " ").trim();
  const literal = result.match(/^"[^"]*"/)?.[0];
  const description = documentation(node) || (literal
    ? "Use a supported string literal such as `" + literal + "` where `" + name + "` is expected."
    : "Use `" + name + "` as a type annotation. " + (result.includes(" | ")
      ? "Narrow the union before accessing a member specific to one alternative."
      : "The alias has no runtime constructor."));
  types.push({ name, params, result, description, file: filename.slice(4, -5) });
}

const printer = ts.createPrinter({ removeComments: true });
/**
 * Collect the exported declarations of a namespace block.
 * @param {import("typescript").ModuleDeclaration} node
 */
function readNamespace(node) {
  const name = node.name.text;
  const owner = namespaces.get(name) ?? {
    name, kind: "namespace", members: [],
    description: documentation(node) || ({
      Reflect: "Perform object operations explicitly, for example `Reflect.get(target, key)`.",
      Intl: "Format dates, numbers and strings with locale-aware constructors such as `new Intl.DateTimeFormat(locale)`.",
      WebAssembly: "Compile and instantiate WebAssembly modules. Await the promise before reading the instance exports.",
      CSS: "Query CSS capabilities with `CSS.supports(property, value)` or escape a selector fragment with `CSS.escape(value)`.",
    })[name],
  };
  namespaces.set(name, owner);
  for (const child of node.body.statements) {
    if (ts.isFunctionDeclaration(child)) addMember(owner, child, name, true);
    if (ts.isVariableStatement(child)) {
      for (const item of child.declarationList.declarations) {
        const id = item.name.text;
        if (!id || !item.type) continue;
        const typeref = printer.printNode(ts.EmitHint.Unspecified, item.type, item.getSourceFile())
          .replace(/\s+/g, " ");
        const usage = id === "JSTag"
          ? "Use `WebAssembly.JSTag` to identify JavaScript exceptions caught inside WebAssembly."
          : "Use `new " + name + "." + id + "(...)` to construct an instance. Check runtime support first.";
        owner.members.push({ name: id, kind: "constant", typeref,
          description: documentation(child) || usage });
      }
    }
    if (ts.isInterfaceDeclaration(child) && !child.name.text.endsWith("Constructor")) {
      const id = name + "." + child.name.text;
      const type = nested.get(id) ?? { name: child.name.text, kind: "interface", members: [],
        description: documentation(child) || "Interface for `" + id + "` values. Access the members on an instance." };
      for (const member of child.members) addMember(type, member, id);
      if (!nested.has(id)) owner.members.push(type);
      nested.set(id, type);
    }
  }
}
for (const filename of fs.readdirSync(dir).sort()) {
  if (!/^lib\.(es(?:5|20\d\d)(?:\.\w+)*|dom(?:\.\w+)*)\.d\.ts$/.test(filename)) continue;
  const tree = ts.createSourceFile(
    filename,
    fs.readFileSync(path.join(dir, filename), "utf8"),
    ts.ScriptTarget.Latest,
    true,
  );
  const statements = tree.statements.flatMap((node) =>
    ts.isModuleDeclaration(node) && node.flags & ts.NodeFlags.GlobalAugmentation
      ? [...node.body.statements] : [node]);
  for (const node of statements) {
    if (process.argv[3] === "typescript") {
      if (ts.isTypeAliasDeclaration(node)) readAlias(node, filename);
      continue;
    }
    if (ts.isModuleDeclaration(node) && node.body?.statements) readNamespace(node);
    if (ts.isVariableStatement(node)) {
      for (const item of node.declarationList.declarations) {
        if (!ts.isIdentifier(item.name) || !item.type) continue;
        const name = item.name.text;
        if (ts.isTypeLiteralNode(item.type)) {
          constructors.push([name, item.type]);
        } else {
          // A global value can implement its own interface (Math, Atomics)
          // or a DOM interface, as in window: Window & typeof globalThis.
          const refs = ts.isIntersectionTypeNode(item.type)
            ? item.type.types : [item.type];
          const matches = (ref) => ts.isTypeReferenceNode(ref)
            && aliasOf(ref.typeName.getText()) === name;
          if (refs.some(matches)) objects.add(name);
          const typeref = compact(item.type);
          const help = documentation(node);
          let description = withReference(null, help, "Window/" + name);
          if (!description || description.startsWith("[MDN Reference]")) {
            description = name.startsWith("on")
              ? "Assign a handler for the `" + name.slice(2) + "` event on the window. Clear the handler with `null`."
              : "Read the global `" + name + "` as a `" + typeref + "` value.";
          }
          variables.set(name, { name, kind: "variable", typeref, description });
        }
      }
    }
    if (ts.isFunctionDeclaration(node) && node.name && node.type) {
      const name = node.name.text;
      const signature = "(" + node.parameters.map(compact).join(", ") + ")";
      const description = name === "createImageBitmap" && node.parameters.length > 2
        ? "Crop the source rectangle at (sx, sy) with size (sw, sh) before creating the bitmap. Await the resulting promise."
        : builtinDocs[name] ?? memberDocs(node, "Window", name);
      functions.push({ name, signature, kind: "function", typeref: compact(node.type), description });
      continue;
    }
    if (!ts.isInterfaceDeclaration(node)) continue;
    const base = node.name.text.replace(/Constructor$/, "");
    if (!base || base.startsWith("_")) continue;
    // The constructor interface describes class members.
    const shared = base !== node.name.text || undefined;
    const name =
      shared && ["String", "Number", "Boolean"].includes(base) ? base : aliasOf(base);
    const owner = globals.get(name) ?? { name, kind: "class", members: [] };
    const description = documentation(node);
    owner.description ??= description && !description.startsWith("[MDN Reference]")
      ? description : withReference(null, description, base);
    if (name === "Iterator" && !owner.description) {
      owner.description = "Read successive values with `next()` until the returned `done` flag is true.";
    }
    globals.set(name, owner);
    const bases =
      node.heritageClauses?.flatMap((c) => c.types.map((b) => b.expression.getText())) ?? [];
    if (bases.length) owner.inherits = bases;
    for (const member of node.members) addMember(owner, member, node.name.text, shared);
  }
}
// The SDK lists only the methods specific to each primitive wrapper.
// Property access also exposes the methods of Object.prototype.
const primitives = new Map([
  ["boolean", "A true or false value. Use `valueOf()` to unbox a Boolean object or `toString()` to format the value."],
  ["number", "A numeric value. Use `toFixed(digits)` for decimal places or `toString(radix)` to change the base."],
  ["string", "A text value. Use `includes(text)` to test for a substring or `slice(start, end)` to extract it."],
]);
// Variables and their interfaces can be declared in separate SDK files.
for (const [name, owner] of globals) {
  if (objects.has(name)) owner.kind = "object";
  if (primitives.has(name)) {
    owner.inherits ??= ["Object"];
    owner.description = primitives.get(name);
  }
  if (owner.inherits) {
    owner.inherits = owner.inherits.join(owner.kind === "object" ? " & " : ",");
  }
  variables.delete(name);
}
for (const [name, declaration] of constructors) {
  const owner = globals.get(aliasOf(name));
  if (!owner) {
    const instance = declaration.members.find(ts.isConstructSignatureDeclaration);
    variables.set(name, { name, kind: "variable", typeref: compact(instance?.type) || name,
      description: "Browser constructor. Check for `" + name + "` on `globalThis` before using it outside a window." });
    continue;
  }
  for (const member of declaration.members) addMember(owner, member, name, true);
}
variables.set("globalThis", { name: "globalThis", kind: "variable", typeref: "typeof globalThis",
  description: "Access global bindings across hosts. For example, check `typeof globalThis.fetch` before using the Fetch API." });
variables.set("undefined", { name: "undefined", kind: "variable", typeref: "undefined",
  description: "A missing value, distinct from `null`. Test with `value === undefined` before using an optional argument." });
const results = [...globals.values(), ...functions, ...namespaces.values(), ...variables.values()];
process.stdout.write(JSON.stringify(process.argv[3] === "typescript" ? types : results));
