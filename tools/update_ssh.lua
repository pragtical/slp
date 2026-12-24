---Generate SSH client options from the portable OpenSSH mdoc manual.

local dir = debug.getinfo(1, "S").source:match("^@(.+[/\\])") or "./"
local gen = dofile(dir .. "generator.lua")

local choices = {
  AddKeysToAgent = "yes no ask confirm",
  AddressFamily = "any inet inet6",
  CanonicalizeHostname = "yes no always",
  ControlMaster = "yes no ask auto autoask",
  FingerprintHash = "md5 sha256",
  LogLevel = "QUIET FATAL ERROR INFO VERBOSE DEBUG DEBUG1 DEBUG2 DEBUG3",
  RequestTTY = "yes no force auto",
  SessionType = "none subsystem default",
  StrictHostKeyChecking = "yes ask accept-new no",
  Tunnel = "yes no point-to-point ethernet",
  UpdateHostKeys = "yes no ask",
  VerifyHostKeyDNS = "yes no ask",
}
for name in
  ([[
  CanonicalizeFallbackLocal CheckHostIP ClearAllForwardings
  EnableEscapeCommandline EnableSSHKeysign ExitOnForwardFailure
  ForkAfterAuthentication ForwardX11 ForwardX11Trusted GatewayPorts
  GSSAPIAuthentication GSSAPIDelegateCredentials HashKnownHosts
  HostbasedAuthentication KbdInteractiveAuthentication
  NoHostAuthenticationForLocalhost PasswordAuthentication PermitLocalCommand
  ProxyUseFdpass PubkeyAuthentication StdinNull StreamLocalBindUnlink
  VisualHostKey
]]):gmatch("%w+")
do
  choices[name] = "yes no"
end

---Extract a short description of an SSH client option.
---@param text string
local function summary(text)
  local words = {}
  for source_line in text:gmatch("[^\n]+") do
    local line = source_line
    if line:match("^%.Pp") or line:match("^%.Bl") then break end
    if line:match("^%.Xr") then
      local name, punctuation = line:match("^%.Xr (%S+) %d+%s*([.,]?)")
      line = name and name .. punctuation or ""
    elseif line:match("^%.") then
      line = line:gsub("^%.%w+ ", ""):gsub("^%.%w+$", "")
    end
    line = line:gsub("\\%-", "-"):gsub("\\&", ""):gsub("\\e", "\\")
    line = line:gsub("Pq (%w+)", "(%1)"):gsub("Ns ", ""):gsub("Ar ", "")
    words[#words + 1] = line
    if line:find("%.$") and #table.concat(words, " ") > 40 then break end
  end
  return (table.concat(words, " "):gsub("%s+([,%.])", "%1"):gsub("%s+", " "))
end

gen.main(function(args)
  local source =
    gen.read(assert(args[1], "Expected an uncompressed ssh_config.5"))
  local dir = gen.languages .. "/ssh_config/libraries/stdlib/"
  local known, output = {}, {}
  for key in gen.read(dir .. "builtins.api"):gmatch("%-%-%-@%w+ ([%w_]+)") do
    known[key:lower()] = true
  end
  local license = assert(source:match("^(.-)\n%.Dd "))
  gen.write(
    dir .. "LICENSE",
    "Option summaries adapted from the OpenSSH client manual.\n"
      .. license:gsub('%.\\" ?', "")
      .. "\n"
  )
  local labeled = source:gsub("\n%.It Cm (%u)", "\n@option.It Cm %1")
  for name, text in
    (labeled .. "\n@option"):gmatch("%.It Cm (%u%w+)\n(.-)\n@option")
  do
    if not known[name:lower()] then
      local desc = summary(text)
      assert(#desc > 10, name)
      local block = "--- "
        .. desc
        .. "\n---@"
        .. (choices[name] and "property " or "directive ")
        .. name
      for option in (choices[name] or ""):gmatch("%S+") do
        block = block .. "\n---@value " .. option
      end
      output[#output + 1] = block
    end
  end
  assert(#output > 0)
  gen.write(dir .. "options.api", table.concat(output, "\n\n") .. "\n")
end)
