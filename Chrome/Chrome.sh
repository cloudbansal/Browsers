#!/bin/bash

# =====================================================================
# 1. PURGE AND WIPE ALL CONFLICTING CACHES
# =====================================================================
# Completely clean out old, ignored user-level policy databases
defaults delete com.google.Chrome 2>/dev/null
defaults delete -g com.google.Chrome 2>/dev/null
sudo defaults delete /Library/Preferences/com.google.Chrome 2>/dev/null

# =====================================================================
# 2. CONSTRUCT RIGID SYSTEM POLICY DIRECTORIES
# =====================================================================
# Ensure standard system paths exist so Chrome can validate policies
sudo mkdir -p /Library/Managed\ Preferences
sudo mkdir -p /Library/Preferences/com.google.Chrome

# =====================================================================
# 3. DEPLOY CLEAN MANAGED PREFERENCES CONFIGURATION
# =====================================================================
# Drop the zero-telemetry and anti-AI payload into place
sudo tee /Library/Managed\ Preferences/com.google.Chrome.plist > /dev/null << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://apple.com">
<plist version="1.0">
<dict>
    <!-- Core Privacy & Telemetry Killswitches (0 Telemetry) -->
    <key>MetricsReportingEnabled</key>
    <false/>
    <key>UrlKeyedAnonymizedDataCollectionEnabled</key>
    <false/>
    <key>ReportDeviceTelemetry</key>
    <false/>
    <key>ReportWebsiteTelemetry</key>
    <false/>
    <key>BreakpadServerAllowed</key>
    <false/>
    <key>DeviceMetricsReportingEnabled</key>
    <false/>
    <key>SearchSuggestEnabled</key>
    <false/>
    <key>BrowserSignin</key>
    <integer>0</integer>
    <key>PasswordManagerEnabled</key>
    <false/>
    <key>AutofillAddressEnabled</key>
    <false/>
    <key>AutofillCreditCardEnabled</key>
    <false/>
    <key>DefaultBrowserSettingEnabled</key>
    <false/>
    <key>PromptForDownloadLocation</key>
    <true/>
    <key>BlockThirdPartyCookies</key>
    <true/>
    <key>GlobalPrivacyControlEnabled</key>
    <true/>
    <key>SafeBrowsingProtectionLevel</key>
    <integer>0</integer>
    <key>PromosEnabled</key>
    <false/>
    <key>NetworkPredictionOptions</key>
    <integer>2</integer>
    <key>SpellCheckServiceEnabled</key>
    <false/>
    <key>DefaultGeocallSetting</key>
    <integer>2</integer>
    <key>WebRtcIPHandlingPolicy</key>
    <string>disable_non_proxied_udp</string>
    <key>ComponentUpdatesEnabled</key>
    <false/>

    <!-- Complete AI & Gemini Engine Destruction (No AI Crap) -->
    <key>GenAiDefaultAvailability</key>
    <integer>2</integer>
    <key>AIModeSettings</key>
    <integer>2</integer>
    <key>GenAiLocalFoundationModelSettings</key>
    <integer>1</integer>
    <key>HelpMeWriteSettings</key>
    <integer>2</integer>
    <key>CreateThemesSettings</key>
    <integer>2</integer>
    <key>HistorySearchSettings</key>
    <integer>2</integer>
    <key>TabOrganizerSettings</key>
    <integer>2</integer>

    <!-- Strict Search Engine Whitelist (No Perplexity or Bing) -->
    <key>ManagedSearchEngines</key>
    <array>
        <dict>
            <key>short_name</key>
            <string>Google</string>
            <key>keyword</key>
            <string>google.com</string>
            <key>url</key>
            <string>https://google.com{searchTerms}</string>
            <key>is_default</key>
            <true/>
        </dict>
    </array>
</dict>
</plist>
EOF

# =====================================================================
# 4. ENFORCE FILE PERMISSIONS & ENROLLMENT RULES
# =====================================================================
# Mandate file ownership by system root so Chrome accepts it as unbypassable
sudo chown root:wheel /Library/Managed\ Preferences/com.google.Chrome.plist
sudo chmod 644 /Library/Managed\ Preferences/com.google.Chrome.plist

# =====================================================================
# 5. PURGE REPLICATED OPTIMIZATION MODEL BINARIES
# =====================================================================
# Clean out pre-existing AI model data and freeze the target cache directory
rm -rf ~/Library/Application\ Support/Google/Chrome/OptimizationGuidePredictionModels 2>/dev/null
mkdir -p ~/Library/Application\ Support/Google/Chrome/OptimizationGuidePredictionModels
chmod 000 ~/Library/Application\ Support/Google/Chrome/OptimizationGuidePredictionModels

# =====================================================================
# 6. RESET CONFIGURATION DAEMONS
# =====================================================================
# Force macOS preferences daemon to pick up the changes immediately
sudo killall cfprefsd

echo "--------------------------------------------------------"
echo " Chrome hardening complete. Relaunch Chrome and check:  "
echo " chrome://policy                                        "
echo "--------------------------------------------------------"
