# 1. WIPE ALL OLD POLICIES IN ONE GO
sudo defaults delete /Library/Preferences/org.mozilla.firefox 2>/dev/null

# 2. ENABLE GLOBAL POLICIES ENGINE
sudo defaults write /Library/Preferences/org.mozilla.firefox EnterprisePoliciesEnabled -bool TRUE

# 3. CORE PRIVACY & TRACKING PROTECTION
sudo defaults write /Library/Preferences/org.mozilla.firefox DisableFirefoxStudies -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox DisableTelemetry -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox DisableFirefoxAccounts -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox PasswordManagerEnabled -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox OfferToSaveLogins -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox DisableFormHistory -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox DontCheckDefaultBrowser -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox NewTabPage -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox DisablePocket -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox NoDefaultBookmarks -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox AlwaysAskWhereToSaveDownloads -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox IPProtectionAvailable -bool TRUE

# Enhanced Tracking Protection Setup
sudo defaults write /Library/Preferences/org.mozilla.firefox EnableTrackingProtection__Value -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox EnableTrackingProtection__Locked -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox EnableTrackingProtection__Cryptomining -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox EnableTrackingProtection__Fingerprinting -bool TRUE

# Strip Sponsored Content and Feeds from Home Page
sudo defaults write /Library/Preferences/org.mozilla.firefox FirefoxHome__SponsoredStories -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox FirefoxHome__SponsoredTopSites -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox FirefoxHome__SponsoredPocket -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox FirefoxHome__TopSites -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox FirefoxHome__Highlights -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox FirefoxHome__Snippets -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox FirefoxHome__Stories -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox FirefoxHome__Weather -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox FirefoxHome__Locked -bool TRUE

# 4. GRANULAR AI RESTRICTIONS (PDF BLOCKED)
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__Default__Value -string "blocked"
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__Default__Locked -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__Translations__Value -string "available"
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__Translations__Locked -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__PDFAltText__Value -string "blocked"
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__PDFAltText__Locked -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__SmartTabGroups__Value -string "blocked"
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__SmartTabGroups__Locked -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__LinkPreviewKeyPoints__Value -string "blocked"
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__LinkPreviewKeyPoints__Locked -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__SidebarChatbot__Value -string "blocked"
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__SidebarChatbot__Locked -bool TRUE
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__SmartWindow__Value -string "blocked"
sudo defaults write /Library/Preferences/org.mozilla.firefox AIControls__SmartWindow__Locked -bool TRUE

# 5. REMOVE SEARCH ENGINES & APPLY DEEP PREFERENCES
sudo defaults write /Library/Preferences/org.mozilla.firefox SearchEngines__Remove -array "Perplexity" "Bing"

sudo defaults write /Library/Preferences/org.mozilla.firefox Preferences__browser.newtabpage.activity-stream.feeds.widgets -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox Preferences__browser.newtabpage.activity-stream.showWidgets -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox Preferences__browser.newtabpage.activity-stream.discoverystream.enabled -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox Preferences__geo.enabled__Value -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox Preferences__geo.enabled__Status -string "locked"
sudo defaults write /Library/Preferences/org.mozilla.firefox Preferences__media.peerconnection.enabled__Value -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox Preferences__media.peerconnection.enabled__Status -string "locked"
sudo defaults write /Library/Preferences/org.mozilla.firefox Preferences__dom.private-attribution.submission.enabled__Value -bool FALSE
sudo defaults write /Library/Preferences/org.mozilla.firefox Preferences__dom.private-attribution.submission.enabled__Status -string "locked"

# 6. REBOOT THE CACHE TO COMMIT THE WHOLE POLICY BUNDLE
sudo killall cfprefsd
