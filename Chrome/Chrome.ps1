# =====================================================================
# 1. PURGE AND WIPE ALL CONFLICTING CACHES
# =====================================================================
# Completely clean out old, conflicting user-level and machine-level Chrome policy keys
Remove-Item -Path "HKCU:\Software\Policies\Google\Chrome" -Recurse -ErrorAction SilentlyContinue
Remove-Item -Path "HKLM:\Software\Policies\Google\Chrome" -Recurse -ErrorAction SilentlyContinue

# =====================================================================
# 2. CONSTRUCT RIGID SYSTEM POLICY DIRECTORIES
# =====================================================================
# Enforce the creation of the system-level Chrome policy keys
$PolicyPath = "HKLM:\Software\Policies\Google\Chrome"
if (!(Test-Path $PolicyPath)) {
    New-Item -Path $PolicyPath -Force | Out-Null
}

# =====================================================================
# 3. DEPLOY CLEAN MANAGED PREFERENCES CONFIGURATION
# =====================================================================
# Core Privacy & Telemetry Killswitches (0 Telemetry)
Set-ItemProperty -Path $PolicyPath -Name "MetricsReportingEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "UrlKeyedAnonymizedDataCollectionEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "ReportDeviceTelemetry" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "ReportWebsiteTelemetry" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "BreakpadServerAllowed" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "DeviceMetricsReportingEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "SearchSuggestEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "BrowserSignin" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "PasswordManagerEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "AutofillAddressEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "AutofillCreditCardEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "DefaultBrowserSettingEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "PromptForDownloadLocation" -Value 1 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "BlockThirdPartyCookies" -Value 1 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "GlobalPrivacyControlEnabled" -Value 1 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "SafeBrowsingProtectionLevel" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "PromosEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "NetworkPredictionOptions" -Value 2 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "SpellCheckServiceEnabled" -Value 0 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "DefaultGeolocationSetting" -Value 2 -Type DWord  # FIXED TYPO
Set-ItemProperty -Path $PolicyPath -Name "WebRtcIPHandlingPolicy" -Value "disable_non_proxied_udp" -Type String
Set-ItemProperty -Path $PolicyPath -Name "ComponentUpdatesEnabled" -Value 0 -Type DWord

# Complete AI & Gemini Engine Destruction (No AI Crap)
Set-ItemProperty -Path $PolicyPath -Name "GenAiDefaultAvailability" -Value 2 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "AIModeSettings" -Value 2 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "GenAILocalFoundationalModelSettings" -Value 1 -Type DWord # FIXED TYPO
Set-ItemProperty -Path $PolicyPath -Name "HelpMeWriteSettings" -Value 2 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "CreateThemesSettings" -Value 2 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "HistorySearchSettings" -Value 2 -Type DWord
Set-ItemProperty -Path $PolicyPath -Name "TabOrganizerSettings" -Value 2 -Type DWord
# Added brand new 2026 missing AI parameters to match intent:
Set-ItemProperty -Path $PolicyPath -Name "GeminiSettings" -Value 2 -Type DWord                  # ADDED
Set-ItemProperty -Path $PolicyPath -Name "TabCompareSettings" -Value 2 -Type DWord              # ADDED
Set-ItemProperty -Path $PolicyPath -Name "DevToolsGenAiSettings" -Value 2 -Type DWord           # ADDED

# Strict Search Engine Whitelist (No Perplexity or Bing)
$SearchEnginePath = "$PolicyPath\ManagedSearchEngines"
if (!(Test-Path $SearchEnginePath)) {
    New-Item -Path $SearchEnginePath -Force | Out-Null
}
Set-ItemProperty -Path $SearchEnginePath -Name "1" -Value '{"short_name": "Google", "keyword": "google.com", "url": "https://google.com{searchTerms}", "is_default": true}' -Type String

# =====================================================================
# 4. ENFORCE FILE PERMISSIONS & ENROLLMENT RULES
# =====================================================================
# Blocks local users from attempting to write overrides in HKCU
$UserPolicyPath = "HKCU:\Software\Policies\Google"
if (Test-Path $UserPolicyPath) {
    $acl = Get-Acl $UserPolicyPath
    $arguments = [System.Security.AccessControl.InheritanceFlags]"ContainerInherit,ObjectInherit", [System.Security.AccessControl.PropagationFlags]"None", [System.Security.AccessControl.AccessControlType]"Deny"
    $rule = New-Object System.Security.AccessControl.RegistryAccessRule ("Everyone", "FullControl", $arguments, "None", "Deny") # FIXED VARIABLE ARGUMENT
    $acl.AddAccessRule($rule)
    Set-Acl $UserPolicyPath $acl
}

# =====================================================================
# 5. PURGE REPLICATED OPTIMIZATION MODEL BINARIES
# =====================================================================
# Clean out pre-existing local Gemini binaries and completely lock the folder
$LocalModelPath = "$env:LOCALAPPDATA\Google\Chrome\User Data\OptimizationGuidePredictionModels"
if (Test-Path $LocalModelPath) {
    Remove-Item -Path $LocalModelPath -Recurse -Force -ErrorAction SilentlyContinue
}
New-Item -ItemType Directory -Path $LocalModelPath -Force | Out-Null

# Secure down directory permissions (deny user write access to prevent 4GB redownloads)
$Acl = Get-Acl $LocalModelPath
$Ar = New-Object System.Security.AccessControl.FileSystemAccessRule($env:USERNAME, "Write", "ContainerInherit,ObjectInherit", "None", "Deny")
$Acl.AddAccessRule($Ar)
Set-Acl $LocalModelPath $Acl

# =====================================================================
# 6. RESET CONFIGURATION DAEMONS
# =====================================================================
gpupdate /force

Write-Host "--------------------------------------------------------"
Write-Host " Chrome hardening complete. Relaunch Chrome and check:  "
Write-Host " chrome://policy                                        "
Write-Host "--------------------------------------------------------"
