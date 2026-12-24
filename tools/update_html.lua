---Refresh from the pinned Microsoft HTML data listed in docs/catalogs.md.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")
local sha256 = dofile(dir .. "sha256.lua")
local write = dofile(dir .. "interfaces.lua")
local json = require "core.json"

local omit = {
  onformchange = true,
  onforminput = true,
  onmousewheel = true,
  mediagroup = true,
  scoped = true,
  seamless = true,
  sorted = true,
}
local notes = {
  ["input.accept"] = "Suggest allowed file types for a file picker, for example `image/*,.pdf`. Validate files again when processing the upload.",
  ["input.alt"] = "Alternative text for an image submit control. Describe the action carried out by the button.",
  ["input.autocomplete"] = "Hint which stored value to offer. For example, use `current-password` on sign-in forms and `new-password` on password creation forms.",
  ["input.disabled"] = "Prevent interaction, validation and submission of this control while the attribute is present.",
  ["input.form"] = "ID of the form that owns this control. Use this to place a control outside its form element.",
  ["input.formaction"] = "Override the destination URL when this submit or image control submits its form.",
  ["input.formenctype"] = "Override the form's encoding for this submission. Use `multipart/form-data` for file uploads.",
  ["input.formmethod"] = "Override the submission method when this control submits the form.",
  ["input.formnovalidate"] = "Skip form validation when submitting with this control. Useful for a save-draft action.",
  ["input.formtarget"] = "Select a browsing context for this submission's result, such as `_blank`.",
  ["input.height"] = "Display height in CSS pixels for an image submit control.",
  ["input.width"] = "Display width in CSS pixels for an image submit control.",
  ["input.src"] = "URL of the image used for an image submit control. Provide a matching `alt` description.",
  ["input.maxlength"] = "Maximum text length in UTF-16 code units. Provide a nonnegative integer.",
  ["input.minlength"] = "Minimum text length in UTF-16 code units. Add `required` to reject empty input.",
  ["input.multiple"] = "Allow multiple files or email addresses for compatible input types.",
  ["input.name"] = "Key used to submit the field. Give related radio buttons the same name to form an exclusive group.",
  ["input.placeholder"] = "Short hint shown while the field is empty. Provide a separate visible label.",
  ["input.popovertarget"] = "ID of the popover controlled by this button input.",
  ["input.popovertargetaction"] = "Choose whether this control shows, hides or toggles the target popover.",
  ["input.readonly"] = "Prevent editing while keeping the field's value available for submission.",
  ["input.required"] = "Require a valid value before form submission. A required checkbox must be checked.",
  ["video.crossorigin"] = "Control credentials for cross-origin video requests, including frames used with a canvas.",
  ["video.autoplay"] = "Ask the browser to start playback automatically. Unmuted playback can require user interaction.",
  ["area.href"] = "Destination URL of the active image map region.",
  ["area.target"] = "Select the browsing context for the linked resource, such as `_self` or `_blank`.",
  ["area.download"] = "Request a download and optionally supply the suggested filename.",
  ["area.ping"] = "Space-separated URLs notified when a user follows this region's link.",
  ["area.rel"] = "Space-separated relationships between the current document and the linked resource.",
  ["area.hreflang"] = "Language tag of the linked resource, for example `en`.",
  ["area.type"] = "Hint at the media type of the linked resource, for example `application/pdf`.",
  ["table.border"] = "Legacy border control. Use CSS borders for new tables.",
  ["script.charset"] = "Legacy script encoding label. Serve JavaScript as UTF-8.",
  ["fencedframe.allow"] = "Specify the permissions policy applied to the embedded content.",
  ["fencedframe.height"] = "Height of the embedded frame in CSS pixels.",
  ["fencedframe.width"] = "Width of the embedded frame in CSS pixels.",
  role = "Specify the accessibility role. Prefer a native element with the appropriate semantics when possible.",
  onpagehide = "Handle the page being hidden during navigation. Check the event's persisted flag for the back-forward cache.",
  onpageshow = "Handle the page being shown, including restoration from the back-forward cache.",
  poster = "URL of a preview image to display before the first video frame is available.",
  shape = "Choose the geometry of the clickable region. Supply the corresponding pixel coordinates in `coords`.",
  coords = "Define the image map region in CSS pixels. A rectangle takes the left, top, right and bottom coordinates.",
  span = "Number of consecutive table columns to which these settings apply. The default is one.",
  colspan = "Number of columns occupied by this cell. Use a positive integer.",
  rowspan = "Number of rows occupied by this cell. Zero extends it through the end of the row group.",
  headers = "Space-separated IDs of the table header cells associated with this data or header cell.",
  scope = "Identify the cells described by this header, for example `col` for the column below it.",
  dirname = "Submit the text direction alongside the field value under the extra form name given here.",
  checked = "Select this checkbox or radio button by default. Omit the attribute for an initially unchecked control.",
  list = "ID of the `datalist` element supplying suggestions for the input.",
  pattern = "Require the entire nonempty value to match this regular expression. Omit the enclosing slashes.",
  step = "Set the increment for numeric or date controls. Use `any` to accept values between steps.",
  ["input.type"] = "Select the input control and its validation rules. For example, `email` requests an email address.",
  ["input.value"] = "Initial value of the control. For a checkbox or radio button this is the value submitted when selected.",
  ["input.min"] = "Smallest permitted value, in the format of the input type. Combine with `max` and `step`.",
  ["input.max"] = "Largest permitted value. Use the same representation as the field, for example `2026-12-31` for a date.",
  ["input.size"] = "Approximate visible width in characters. Use `maxlength` to restrict the actual input length.",
  ["video.src"] = "URL of the video to play. For multiple encodings, provide child `source` elements instead.",
  ["video.controls"] = "Display the browser's native controls for playback, volume and seeking.",
  ["video.loop"] = "Start playback again when the video reaches its end.",
  ["video.muted"] = "Start playback with audio muted.",
  ["video.preload"] = "Hint how much video data to fetch before playback. Choose `metadata` to request the duration and dimensions.",
  ["video.width"] = "Width of the video player in CSS pixels.",
  ["video.height"] = "Height of the video player in CSS pixels.",
  ["area.alt"] = "Describe the purpose of the link for users who cannot see the image map.",
}
local values = {
  contenteditable = "true false plaintext-only",
  ["script.type"] = "module importmap application/json text/javascript speculationrules",
  ["form.method"] = "get post dialog",
  ["button.formmethod"] = "get post dialog",
  ["input.formmethod"] = "get post dialog",
  ["link.rel"] = "stylesheet icon preload preconnect canonical alternate manifest modulepreload dns-prefetch prefetch",
  ["a.rel"] = "alternate author bookmark external help license next nofollow noopener noreferrer opener prev search tag",
  ["area.rel"] = "alternate author bookmark external help license next nofollow noopener noreferrer opener prev search tag",
  decoding = "sync async auto",
  fetchpriority = "high low auto",
  loading = "lazy eager",
  wrap = "soft hard",
  enctype = "application/x-www-form-urlencoded multipart/form-data text/plain",
}

---Extract a summary from a plain or structured HTML description.
---@param entry table
local function summary(entry)
  local doc = entry.description
  if type(doc) == "table" then doc = doc.value end
  if not doc then return end
  local first = doc:match("^[^\n]+")
  if first then
    return (
      first
        :gsub("%s+$", "")
        :gsub("%s*Possible values are:$", "")
        :gsub("%[([^%]]+)%]%b()", "%1")
    )
  end
end

gen.main(function(args)
  local content = gen.read(assert(args[1], "Expected browsers.html-data.json"))
  assert(
    sha256(content)
      == "0b9746e50bdc07c2c8408e32652aab23a5600209ec236c4e36ee7c9b208a2f6a",
    "Unexpected HTML data"
  )
  local data = assert(json.decode(content))
  local sets, shared, files = {}, {}, {}
  for _, a in ipairs(data.globalAttributes) do
    shared[a.name] = summary(a)
  end
  for _, s in ipairs(data.valueSets) do
    sets[s.name] = s.values
  end

  ---Collect distinct attributes and value choices for an element.
  ---@param list table[]
  ---@param scope? string
  ---@param entries table
  local function attributes(list, scope, entries)
    local seen = {}
    for _, a in ipairs(list) do
      local name = a.name
      if not seen[name] and not omit[name] then
        seen[name] = true
        local key = scope and scope .. "." .. name or name
        local options = {}
        for _, v in ipairs(a.values or sets[a.valueSet] or {}) do
          if
            v.name ~= "" and not (key == "input.type" and v.name == "datetime")
          then
            options[v.name] = true
          end
        end
        for v in (values[key] or values[name] or ""):gmatch("%S+") do
          options[v] = true
        end
        local doc = notes[key] or notes[name] or summary(a) or shared[name]
        assert(doc and #doc > 0, "Missing documentation for " .. key)
        entries[#entries + 1] = {
          name = name,
          kind = "attribute",
          scope = scope,
          documentation = doc,
          extra = { values = gen.keys(options) },
        }
      end
    end
  end
  local global = {}
  attributes(data.globalAttributes, nil, global)
  files["builtins.api"] = write.annotations(global)
  for _, element in ipairs(data.tags) do
    local name = element.name
    assert(name:match("^[a-z0-9%-]+$"))
    local entries = {
      {
        kind = "element",
        name = name,
        documentation = assert(summary(element)),
        extra = {},
      },
    }
    attributes(element.attributes, name, entries)
    files[name .. ".api"] = write.annotations(entries)
  end
  for file, source in pairs(files) do
    gen.write(gen.languages .. "/html/libraries/stdlib/" .. file, source)
  end
  print("HTML", #data.tags, #global)
end)
