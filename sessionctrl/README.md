# SessionCTRL Chocolatey package

Chocolatey package source for [SessionCTRL](https://sessionctrl.pages.dev), the offline-first Windows workspace for RDP, SSH, SFTP/SCP and PowerShell sessions with built-in network and Windows admin tools and an encrypted local password vault.

This package is maintained by the software author, Avraham Chocron ([avicho101](https://github.com/avicho101)).

## Package details

- **Package ID:** `sessionctrl`
- **Version:** `0.114.5`
- **Installer:** Official per-machine x64 MSI from the GitHub release:
  `https://github.com/avicho101/SessionCTRL/releases/download/v0.114.5/SessionCTRL-0.114.5-x64.msi`
- **SHA-256:** `1d7684e76015800a6a4ef6bd4ec4ac0b983f1efebc0bf9301bec53aa591e876e`
  (matches `SHA256SUMS.txt` in the release)
- **License:** MIT (https://github.com/avicho101/SessionCTRL/blob/main/LICENSE)
- **Project source:** https://github.com/avicho101/SessionCTRL
- **Requirements:** Windows 10 version 2004 (build 19041) or later, or Windows 11, x64; Microsoft Edge WebView2 Runtime for the SSH/PowerShell terminals and shortcut previews.

## Build

```powershell
choco pack sessionctrl.nuspec
```

## Install locally for testing

```powershell
choco install sessionctrl --source . --debug --verbose
choco uninstall sessionctrl --debug --verbose
```

## Push to the Chocolatey Community Repository

Requires a Chocolatey community account API key configured for `https://push.chocolatey.org/`:

```powershell
choco apikey add --source https://push.chocolatey.org/ --key <API_KEY>
choco push sessionctrl.0.114.5.nupkg --source https://push.chocolatey.org/
```
