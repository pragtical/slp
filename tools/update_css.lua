---Generate property, pseudo-class and pseudo-element interfaces from CSS data.

-- Run with pragtical run tools/update_css.lua [browsers.css-data.json]

-- The CSS data from microsoft/vscode-custom-data used to generate
-- the CSS property and selector interfaces is distributed under this license.
--
-- MIT License
--
-- Copyright (c) Microsoft Corporation.
--
-- Permission is hereby granted, free of charge, to any person obtaining a copy
-- of this software and associated documentation files (the "Software"), to deal
-- in the Software without restriction, including without limitation the rights
-- to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
-- copies of the Software, and to permit persons to whom the Software is
-- furnished to do so, subject to the following conditions:
--
-- The above copyright notice and this permission notice shall be included in all
-- copies or substantial portions of the Software.
--
-- THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
-- IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
-- FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
-- AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
-- LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
-- OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
-- SOFTWARE

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local sha256 = dofile(dir .. "sha256.lua")
local core = require "core"
local json = require "core.json"
local regex = require "regex"

local revision = "f7e2fd8071f51ca72b76508639599dedb1549296"
local url = "https://raw.githubusercontent.com/microsoft/vscode-custom-data/"
  .. revision
  .. "/web-data/data/browsers.css-data.json"
local digest =
  "3536968d4a448ab69971a101947dd1af2efab7d553c37a25f2ff46fabc43f360"

local descriptions = {
  ["-webkit-background-composite"] = "Legacy WebKit operation for compositing background layers. Use standard blending features for new designs.",
  ["-webkit-margin-bottom-collapse"] = "Legacy WebKit setting controlling how the bottom margin collapses with adjoining margins.",
  ["-webkit-margin-collapse"] = "Legacy WebKit shorthand for collapsing a block's adjacent top and bottom margins. Browser support is limited.",
  ["-webkit-margin-start"] = "Legacy logical margin at the start of the inline axis. Use `margin-inline-start` for portable styles.",
  ["-webkit-margin-top-collapse"] = "Legacy WebKit control for the top margin's participation in margin collapsing.",
  ["-webkit-padding-start"] = "Legacy logical padding before the inline content. Use `padding-inline-start` in new rules.",
  ["-webkit-tap-highlight-color"] = "Set the translucent overlay drawn while tapping a link or interactive region on supported touch browsers.",
  ["-webkit-text-fill-color"] = "Set the foreground fill of glyphs independently of the text stroke. Supply a `color` fallback.",
  ["-webkit-text-stroke"] = "Shorthand for glyph outline width and color, for example `1px black`.",
  ["-webkit-text-stroke-color"] = "Select the outline color of glyphs. Set a nonzero stroke width to make the outline visible.",
  ["-webkit-text-stroke-width"] = "Set the thickness of the glyph outline. Zero disables the stroke.",
  ["-webkit-touch-callout"] = "Control the callout displayed after a long press in supporting WebKit browsers.",
  ["-webkit-user-drag"] = "WebKit-specific control over whether the element can be dragged. The default depends on the element.",
  ["page-margin-safety"] = "Control how page margins account for a printer's unprintable area. Support varies across print engines.",
  ["scroll-axis-lock"] = "Control whether scrolling can lock to one axis. Use `none` on a two-dimensional canvas that should pan diagonally.",
  ["window-drag"] = "Mark an area of a supporting application window as a drag handle. Keep interactive controls outside draggable regions.",
}

---Retrieve the pinned CSS data when the caller supplies no local copy.
local function download()
  local http = require "core.http"
  local first = #core.threads + 1
  local done, body, message
  http.get(url, {}, {
    timeout = 30,
    decode_json = false,
    ---Retain the response body only for a successful download.
    ---@param ok boolean
    ---@param err? string
    ---@param data? string
    ---@param response? table
    on_done = function(ok, err, data, response)
      done = true
      if ok and response.status == 200 then
        body = data
      else
        message = err or ("HTTP " .. response.status)
      end
    end,
  })
  -- 'run' has no editor window or event loop. Drive just the background
  -- coroutine created by core.http and any redirects it schedules.
  while not done do
    local thread =
      assert(core.threads[first], "HTTP request stopped before completion")
    local ok, delay, err = coroutine.resume(thread.cr)
    assert(ok, delay)
    if coroutine.status(thread.cr) == "dead" then
      assert(delay, err)
      first = first + 1
    else
      system.sleep(delay or 0)
    end
  end
  return assert(body, message)
end

local groups = {
  global = "inherit initial unset revert revert-layer",
  color = "transparent currentColor black silver gray white maroon red purple fuchsia green lime olive yellow navy blue teal aqua orange rebeccapurple rgb() rgba() hsl() hsla() hwb() lab() lch() oklab() oklch() color() color-mix()",
  ["line-width"] = "thin medium thick",
  ["line-style"] = "none hidden dotted dashed solid double groove ridge inset outset",
  ["easing-function"] = "linear ease ease-in ease-out ease-in-out step-start step-end cubic-bezier() steps()",
  layer = "cover contain auto repeat no-repeat repeat-x repeat-y round space border-box padding-box content-box",
  position = "left center right top bottom",
  image = "url() linear-gradient() radial-gradient() conic-gradient() image-set()",
  length = "0 calc() min() max() clamp()",
  ["generic-family"] = "serif sans-serif monospace cursive fantasy system-ui ui-serif ui-sans-serif ui-monospace ui-rounded math emoji fangsong",
}

local extra = {
  margin = { "length" },
  padding = { "length" },
  inset = { "length" },
  ["scroll-margin"] = { "length" },
  ["scroll-padding"] = { "length" },
  ["border-width"] = { "line-width", "length" },
  ["background-size"] = { "length" },
  border = { "color", "line-width", "line-style" },
  background = { "color", "image", "position", "length", "layer" },
  ["background-position"] = { "position" },
  ["font-family"] = { "generic-family" },
  transition = { "easing-function" },
  animation = { "easing-function" },
  outline = { "color", "line-width", "line-style" },
  ["text-decoration"] = { "color" },
  ["box-shadow"] = { "color" },
  ["text-shadow"] = { "color" },
}

-- Complete declarations double as examples in property and value help.
local examples = {
  background = {
    "background: #f4f4f4;",
    'background: url("hero.png") center / cover no-repeat;',
    'background: url("logo.svg") left top no-repeat, #fff;',
  },
  border = { "border: 1px solid #444;", "border: none;" },
  ["border-radius"] = {
    "border-radius: 1rem;",
    "border-radius: 10px 20px / 30px 40px;",
  },
  flex = { "flex: 1;", "flex: 1 0 12rem;", "flex: none;" },
  font = { "font: italic bold 1rem / 1.5 sans-serif;" },
  transition = {
    "transition: opacity 200ms ease-in;",
    "transition: color 1s, transform 300ms linear;",
  },
  ["background-position"] = {
    "background-position: center;",
    "background-position: right 1rem bottom 10%;",
  },
  ["background-size"] = {
    "background-size: cover;",
    "background-size: 50% auto;",
  },
  gap = { "gap: 1rem;", "gap: 1rem 2rem;" },
}
for _, name in ipairs({
  "margin",
  "padding",
  "inset",
  "scroll-margin",
  "scroll-padding",
  "border-width",
  "border-color",
  "border-style",
}) do
  local samples = {
    ["border-color"] = { "red", "blue", "teal", "black" },
    ["border-style"] = { "solid", "dashed", "dotted", "double" },
  }
  local units = samples[name] or { "1px", "2px", "3px", "4px" }
  local cases = {
    "all",
    "vertical | horizontal",
    "top | horizontal | bottom",
    "top | right | bottom | left",
  }
  examples[name] = {}
  for i, label in ipairs(cases) do
    local value = name == "margin" and i == 2 and "0 auto"
      or table.concat(units, " ", 1, i)
    examples[name][i] = name .. ": " .. value .. "; /* " .. label .. " */"
  end
end

local identifier = assert(regex.compile([[^[\w-]+(?: [\w-]+|\(\))?$]]))
local keyword =
  assert(regex.compile([[(?<![\w-])[a-zA-Z][a-zA-Z0-9-]*(?:\(\))?]]))

---Convert a property and its value syntax into an interface record.
---@param prop table
local function property(prop)
  local name, syntax = prop.name, prop.syntax or ""
  -- Keep keywords and callable names in the value list, separate from documentation.
  local values, sets = {}, {}
  for _, v in ipairs(prop.values or {}) do
    if identifier:match(v.name) then values[v.name] = true end
  end
  local grammar = syntax:gsub("<[^>]*>", ""):gsub("{[^}]*}", "")
  for value in keyword:gmatch(grammar) do
    values[value] = true
  end
  for _, key in ipairs(extra[name] or {}) do
    sets[key] = true
  end
  for key in pairs(groups) do
    if syntax:find("<" .. key .. ">", 1, true) then sets[key] = true end
  end
  if syntax:find("<length[- ]") then sets.length = true end
  if name:match("%-color$") then sets.color = true end
  if name:match("border%-style$") then sets["line-style"] = true end
  if name == "display" then
    values.flexbox, values["inline-flexbox"], values.box = nil, nil, nil
  end
  if name == "text-align" then values["match-parent"] = true end
  for value in groups.global:gmatch("%S+") do
    values[value] = nil
  end
  -- Keep explicit choices first, then shared families and global keywords.
  local choices = gen.keys(values)
  local names = gen.keys(sets)
  names[#names + 1] = "global"
  for _, key in ipairs(names) do
    for value in groups[key]:gmatch("%S+") do
      if not values[value] then
        choices[#choices + 1] = value
        values[value] = true
      end
    end
  end
  return {
    kind = "property",
    name = name,
    documentation = type(prop.description) == "string"
        and prop.description:find("%S")
        and prop.description
      or descriptions[name],
    extra = { examples = examples[name], values = choices },
  }
end

-- The upstream data uses the same name for the simple and functional
-- forms. Keep one row per spelling and show optional arguments by example.
-- https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Selectors/Pseudo-classes
-- https://developer.mozilla.org/en-US/docs/Web/CSS/Reference/Selectors/Pseudo-elements
local functions = {
  [":active-view-transition-type"] = {
    "types",
    ":active-view-transition-type(slide)",
  },
  [":dir"] = { "direction", "p:dir(rtl)" },
  [":has"] = { "relative-selector-list", "article:has(> img)" },
  [":host-context"] = { "compound-selector", ":host-context(.dark)" },
  [":is"] = { "selector-list", ":is(h1, h2, h3)" },
  [":lang"] = { "language-ranges", "q:lang(fr)" },
  [":not"] = { "selector-list", "input:not(:disabled, [readonly])" },
  [":nth-child"] = {
    "An+B [of selector-list]",
    "li:nth-child(2n + 1 of .item)",
  },
  [":nth-last-child"] = {
    "An+B [of selector-list]",
    "tr:nth-last-child(-n + 3)",
  },
  [":nth-last-of-type"] = { "An+B", "p:nth-last-of-type(2)" },
  [":nth-of-type"] = { "An+B", "tr:nth-of-type(even)" },
  [":state"] = { "identifier", "my-panel:state(expanded)" },
  [":where"] = { "selector-list", ":where(nav, aside) a" },
  [":-ms-lang"] = { "languages", "p:-ms-lang(en, fr)" },
  ["::highlight"] = { "name", "::highlight(search-results)" },
  ["::part"] = { "part-names", "my-menu::part(button)" },
  ["::picker"] = { "type", "::picker(select)" },
  ["::scroll-button"] = { "direction", ".gallery::scroll-button(right)" },
  ["::slotted"] = { "compound-selector", "slot::slotted(.title)" },
}
for _, name in ipairs { ":matches", ":-moz-any", ":-webkit-any" } do
  functions[name] = { "selector-list", name .. "(h1, h2)" }
  descriptions[name] =
    "Legacy selector-list matcher. Use `:is()` for new styles."
end
for _, part in ipairs { "group", "group-children", "image-pair", "new", "old" } do
  local name = "::view-transition-" .. part
  functions[name] = { "name-or-*", name .. "(hero)" }
end

local usage = {
  [":hover"] = "a:hover { text-decoration: underline; }",
  [":focus-visible"] = "button:focus-visible { outline: 2px solid; }",
  [":focus-within"] = "form:focus-within",
  [":checked"] = "input:checked + label",
  [":disabled"] = "button:disabled",
  [":host"] = ":host(.compact)",
  [":heading"] = ":heading(1, 2)",
  [":first"] = "@page :first",
  [":left"] = "@page :left",
  [":right"] = "@page :right",
  ["::before"] = '.required::before { content: "*"; }',
  ["::after"] = "a::after { content: attr(href); }",
  ["::marker"] = "li::marker { color: teal; }",
  ["::placeholder"] = "input::placeholder { opacity: 0.8; }",
  ["::selection"] = "::selection { background: gold; }",
  ["::cue"] = "video::cue(b)",
  ["::cue-region"] = "video::cue-region(#captions)",
  ["::file-selector-button"] = "input[type=file]::file-selector-button",
  ["::-webkit-scrollbar"] = ".list::-webkit-scrollbar { width: 8px; }",
}

-- Fill missing summaries and provide current syntax for older entries.
local help = {
  [":active-view-transition-type"] = "Match the root during a view transition with any of the named types.",
  [":xr-overlay"] = "Style an element while it serves as the DOM overlay for an immersive WebXR session.",
  [":not"] = "Exclude elements matching any selector in the list. The most specific argument sets the specificity.",
  [":host"] = "Match the shadow host from its shadow tree. Use `:host(selector)` to test the host against a compound selector.",
  [":target-within"] = "Removed draft selector for an element containing the URL target. Use `:is(:target, :has(:target))` instead.",
  ["::cue"] = "Style WebVTT cues in a media element. Use `::cue(selector)` to target matching cue nodes.",
  ["::cue-region"] = "Style WebVTT cue regions, optionally restricting the match with a region selector. Support is limited.",
  ["::shadow"] = "Obsolete shadow tree selector. Use `::part()` for parts exposed by a component.",
  ["::-moz-focus-inner"] = "Firefox's inner focus border and padding on buttons. Keep a visible keyboard focus indicator.",
  ["::-moz-focus-outer"] = "Firefox's outer focus ring on a range input. Keep a visible keyboard focus indicator.",
  ["::-webkit-file-upload-button"] = "WebKit's file picker button. Prefer `::file-selector-button`.",
  ["::-webkit-input-placeholder"] = "WebKit's placeholder text in an empty field. Prefer `::placeholder`.",
  ["::-webkit-keygen-select"] = "Legacy selector for the internal menu of the obsolete `keygen` element.",
  ["::-webkit-inner-spin-button"] = "Style the inner stepper of a numeric input in supporting browsers.",
  ["::-webkit-outer-spin-button"] = "Style the outer stepper of a numeric input in supporting browsers.",
  ["::-webkit-meter-bar"] = "Style the background bar of a meter independently of its value.",
  ["::-webkit-meter-even-less-good-value"] = "Style a meter's value in the least favorable range.",
  ["::-webkit-meter-optimum-value"] = "Style a meter's value in its optimum range.",
  ["::-webkit-meter-suboptimum-value"] = "Style a meter's value in its suboptimal range.",
  ["::-webkit-progress-bar"] = "Style the track behind the value of a progress indicator.",
  ["::-webkit-progress-inner-element"] = "Target the internal wrapper around the progress bar and its value.",
  ["::-webkit-progress-value"] = "Style the filled portion of a progress indicator.",
  ["::-webkit-resizer"] = "Style the resize handle of a resizable element such as a textarea.",
  ["::-webkit-scrollbar"] = "Set the dimensions or appearance of a scrollbar. Prefer `scrollbar-width` and `scrollbar-color` when sufficient.",
  ["::-webkit-scrollbar-button"] = "Style the buttons at the ends of the scrollbar.",
  ["::-webkit-scrollbar-corner"] = "Style the corner where horizontal and vertical scrollbars meet.",
  ["::-webkit-scrollbar-thumb"] = "Style the draggable thumb. Maintain contrast with the track.",
  ["::-webkit-scrollbar-track"] = "Style the track underneath the scrollbar thumb.",
  ["::-webkit-scrollbar-track-piece"] = "Style a portion of the scrollbar track on either side of its thumb.",
  ["::-webkit-search-cancel-button"] = "Style the clear button in a search input containing text.",
  ["::-webkit-search-decoration"] = "Style the decorative icon inside a search input.",
  ["::-webkit-search-results-button"] = "Style the results menu button in a search input.",
  ["::-webkit-search-results-decoration"] = "Target the decoration for a search field with a results menu.",
  ["::-webkit-slider-runnable-track"] = "Style the track along which a range input's thumb moves.",
  ["::-webkit-slider-thumb"] = "Style the draggable handle of a range input.",
  ["::-webkit-textfield-decoration-container"] = "Target the internal wrapper around text field decorations.",
}
for suffix, part in pairs {
  bubble = "popup",
  ["bubble-arrow"] = "pointer",
  ["bubble-arrow-clipper"] = "pointer clipping box",
  ["bubble-heading"] = "heading",
  ["bubble-message"] = "message",
  ["bubble-text-block"] = "text container",
} do
  help["::-webkit-validation-" .. suffix] = "Legacy WebKit selector for the "
    .. part
    .. " of a form validation message."
end

-- Newer than the pinned snapshot. See CSS Overflow 5 and View Transitions 2.
local additions = {
  [":heading"] = "Match any heading. Use `:heading(1, 2)` to select particular heading levels.",
  [":target-before"] = "Match scroll markers before the current marker in a group.",
  [":target-after"] = "Match scroll markers after the current marker in a group.",
  ["::column"] = "Select each generated column of a multi-column container, for example to set a scroll snap position.",
  ["::search-text"] = "Style text matched by the browser's find command. Add `:current` for the active result.",
  ["::scroll-button"] = "Generate a directional button on a scroll container. Set `content` to display it.",
  ["::view-transition-group-children"] = "Select the wrapper containing nested transition groups for a named view transition.",
}

---Write the selector catalog with its documented usage forms.
---@param data table
local function selectors(data)
  local records = {}
  ---Separate the pseudo selector's spelling from its colon prefix.
  ---@param name string
  ---@param description string
  ---@param status? string
  local function add(name, description, status)
    local marker, spelling = name:match("^(::?)([%w%-]+)$")
    assert(spelling, name)
    if records[name] then return end
    local form = functions[name]
    local summary =
      assert(help[name] or descriptions[name] or description, name)
    if status == "experimental" then summary = "Experimental. " .. summary end
    if spelling:sub(1, 1) == "-" then
      summary = "Vendor-specific. " .. summary
    end
    records[name] = {
      kind = marker == ":" and "pseudoClass" or "pseudoElement",
      name = spelling,
      declaration = form and name .. "(" .. form[1] .. ")" or name,
      documentation = summary,
      extra = { examples = { form and form[2] or usage[name] } },
    }
  end
  for _, group in ipairs { data.pseudoClasses, data.pseudoElements } do
    for _, entry in ipairs(group) do
      add(entry.name, entry.description, entry.status)
    end
  end
  for name, summary in pairs(additions) do
    add(name, summary, "experimental")
  end
  local entries = {}
  for _, name in ipairs(gen.keys(records)) do
    entries[#entries + 1] = records[name]
  end
  return entries
end

gen.main(function(args)
  assert(
    #args <= 1,
    "Usage: pragtical run tools/update_css.lua [browsers.css-data.json]"
  )
  local content = args[1] and gen.read(args[1]) or download()
  assert(
    sha256(content) == digest,
    "CSS source differs from the pinned revision"
  )
  local data = assert(json.decode(content))
  local properties = data.properties
  table.sort(properties, function(a, b) return a.name < b.name end)
  local entries = {}
  for i, prop in ipairs(properties) do
    entries[i] = property(prop)
  end
  local write = dofile(dir .. "interfaces.lua")
  gen.write(
    gen.languages .. "/css/libraries/stdlib/properties.api",
    write.annotations(entries)
  )
  local pseudos = selectors(data)
  gen.write(
    gen.languages .. "/css/libraries/stdlib/selectors.api",
    write.annotations(pseudos)
  )
  print("css", #properties, #pseudos)
end)
