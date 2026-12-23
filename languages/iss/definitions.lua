return {
  ["operators"] = { "." },
  ["version"] = 1,
  ["embeds"] = { "Pascal" },
  ["language"] = "innosetup",
  ["files"] = { "%.iss$", "%.iss%.in$", "%.inno$" },
  ["words"] = {
    ["function"] = "AllowNoIcons AppId AppName AppPublisher AppPublisherURL AppSupportURL AppUpdatesURL AppVerName AppVersion ArchitecturesAllowed ArchitecturesInstallIn64BitMode Compression DefaultDirName DefaultGroupName DisableDirPage DisableFinishedPage DisableProgramGroupPage DisableReadyPage OutputBaseFilename PrivilegesRequired PrivilegesRequiredOverridesAllowed SolidCompression UninstallFilesDir Uninstallable WizardStyle",
    ["keyword"] = "Code Components CustomMessages Dirs Files INI Icons InstallDelete LangOptions Languages Local Messages Registry Run Setup Tasks Types UninstallDelete UninstallRun UserInfoPage any int private protected public str void",
    ["literal"] = "False No True Yes false no true yes",
    ["type"] = "not",
  },
}
