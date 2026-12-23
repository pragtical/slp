return {
  ["operators"] = {},
  ["version"] = 1,
  ["language"] = "SSH config",
  ["files"] = { "/ssh/config$", "/%.ssh/config$", "/sshd?_config$" },
  ["words"] = {
    ["function"] = "Host ProxyCommand",
    ["keyword"] = "AddressFamily BatchMode CheckHostIP Ciphers ConnectTimeout EscapeChar ForwardAgent ForwardX11 ForwardX11Trusted GSSAPIAuthentication GSSAPIDelegateCredentials GSSAPIKeyExchange GSSAPITrustDNS HashKnownHosts Hostname HostbasedAuthentication IdentitiesOnly IdentityFile MACs PermitLocalCommand Port RekeyLimit SendEnv StrictHostKeyChecking Tunnel TunnelDevice User VisualHostKey",
    ["literal"] = "any ask no yes",
    ["type"] = "Subsystem",
  },
}
